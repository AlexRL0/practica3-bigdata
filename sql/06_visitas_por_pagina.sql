SELECT pagina, COUNT(*) AS total_visitas
FROM clickstream_db.clickstream_events
GROUP BY pagina
ORDER BY total_visitas DESC;
