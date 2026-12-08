import json
import time
from pathlib import Path
import boto3

STREAM_NAME = "clickstream-demo"
REGION = "us-east-1"

archivo = Path("datos/eventos_json.jsonl")
eventos = [json.loads(linea) for linea in archivo.read_text(encoding="utf-8").splitlines() if linea.strip()]

if not eventos:
    raise ValueError("La muestra original no puede estar vacía")

kinesis = boto3.client("kinesis", region_name=REGION)
total = 0

print("Reenviando eventos originales para conversion a Parquet...")
for evento in eventos:
    kinesis.put_record(
        StreamName=STREAM_NAME,
        Data=(json.dumps(evento) + "\n").encode("utf-8"),
        PartitionKey=evento["usuario"],
    )
    total += 1
    print(f"Evento {total} enviado: {evento}")
    time.sleep(1)

print(f"Total de eventos enviados: {total}")
