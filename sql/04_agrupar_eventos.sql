SELECT usuario, pagina, COUNT(*) AS total
FROM clickstream_db.clickstream_events
GROUP BY usuario, pagina
ORDER BY total DESC;
