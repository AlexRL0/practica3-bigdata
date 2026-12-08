WITH comparacion AS (
  SELECT usuario, pagina, "timestamp", 1 AS diferencia
  FROM clickstream_db.clickstream_events
  UNION ALL
  SELECT usuario, pagina, "timestamp", -1 AS diferencia
  FROM clickstream_db.clickstream_events_parquet
)
SELECT COUNT(*) AS grupos_con_diferencias
FROM (
  SELECT usuario, pagina, "timestamp"
  FROM comparacion
  GROUP BY usuario, pagina, "timestamp"
  HAVING SUM(diferencia) <> 0
) AS diferencias;
