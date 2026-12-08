SELECT usuario, COUNT(*) AS total_eventos
FROM clickstream_db.clickstream_events
WHERE "timestamp" LIKE 'FECHA_PLACEHOLDER%'
GROUP BY usuario
ORDER BY total_eventos DESC
LIMIT 10;
