SELECT usuario, pagina, COUNT(*) AS total_eventos
FROM clickstream_db.clickstream_events
WHERE "timestamp" LIKE 'FECHA_PLACEHOLDER%'
GROUP BY usuario, pagina
ORDER BY total_eventos DESC;
