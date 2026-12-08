import json
import random
import time
from datetime import datetime, timezone
import boto3

STREAM_NAME = "clickstream-demo"
REGION = "us-east-1"

kinesis = boto3.client("kinesis", region_name=REGION)
usuarios = ["user1", "user2", "user3"]
paginas = ["/inicio", "/productos", "/contacto", "/checkout"]
total_eventos = 0

print(f"Enviando datos a {STREAM_NAME} en {REGION}...")
print("Pulsa Ctrl+C para detener el productor.")

try:
    while True:
        evento = {
            "usuario": random.choice(usuarios),
            "pagina": random.choice(paginas),
            "timestamp": datetime.now(timezone.utc).isoformat(),
        }
        kinesis.put_record(
            StreamName=STREAM_NAME,
            Data=(json.dumps(evento) + "\n").encode("utf-8"),
            PartitionKey=evento["usuario"],
        )
        total_eventos += 1
        print(f"Evento {total_eventos} enviado: {evento}")
        time.sleep(1)
except KeyboardInterrupt:
    print("\nProductor detenido.")
    print(f"Total de eventos enviados: {total_eventos}")
