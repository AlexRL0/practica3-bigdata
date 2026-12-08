CREATE EXTERNAL TABLE IF NOT EXISTS clickstream_db.clickstream_events_parquet (
  usuario STRING,
  pagina STRING,
  `timestamp` STRING
)
STORED AS PARQUET
LOCATION 's3://BUCKET_DATOS_PLACEHOLDER/parquet/';
