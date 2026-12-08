CREATE EXTERNAL TABLE IF NOT EXISTS clickstream_db.clickstream_events (
 usuario STRING,
 pagina STRING,
 `timestamp` STRING
)
ROW FORMAT SERDE 'org.openx.data.jsonserde.JsonSerDe'
LOCATION 's3://__BUCKET_DATOS__/json/';
