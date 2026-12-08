#!/usr/bin/env bash
set -euo pipefail

ARCHIVO="$1"
NOMBRE=$(basename "$ARCHIVO" .sql)
FECHA="${FECHA:-$(date -u +%F)}"
mkdir -p datos/resultados_athena

CONSULTA=$(sed "s|FECHA_PLACEHOLDER|${FECHA}|g" "$ARCHIVO")

echo "=== CONSULTA: $NOMBRE ==="
echo "$CONSULTA"

ID=$(aws athena start-query-execution \
  --query-string "$CONSULTA" \
  --work-group primary \
  --result-configuration "OutputLocation=${ATHENA_OUTPUT}" \
  --query 'QueryExecutionId' \
  --output text)

echo "Query ID: $ID"

for intento in {1..30}; do
  ESTADO=$(aws athena get-query-execution \
    --query-execution-id "$ID" \
    --query 'QueryExecution.Status.State' \
    --output text)
  case "$ESTADO" in
    SUCCEEDED) break ;;
    FAILED|CANCELLED)
      aws athena get-query-execution --query-execution-id "$ID" --query 'QueryExecution.Status'
      exit 1
      ;;
  esac
  sleep 2
done

if [ "$ESTADO" != "SUCCEEDED" ]; then
  echo "Consulta todavía pendiente: $ID"
  exit 1
fi

echo "=== RESULTADOS ==="
aws athena get-query-results \
  --query-execution-id "$ID" \
  --output json |
  jq -r '.ResultSet.Rows[] | [.Data[] | (.VarCharValue // "")] | @tsv' |
  tee "datos/resultados_athena/${NOMBRE}.tsv"

echo "=== ESTADISTICAS ==="
aws athena get-query-execution \
  --query-execution-id "$ID" \
  --query 'QueryExecution.Statistics' |
  tee "datos/resultados_athena/${NOMBRE}_estadisticas.json"

echo "=== CONSULTA COMPLETADA ==="
