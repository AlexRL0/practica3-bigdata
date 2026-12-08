SELECT *
FROM clickstream_db.clickstream_events
WHERE pagina = '/checkout'
ORDER BY "timestamp";
