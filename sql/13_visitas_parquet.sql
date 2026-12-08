SELECT pagina, COUNT(*) AS total_visitas
FROM clickstream_db.clickstream_events_parquet
GROUP BY pagina
ORDER BY total_visitas DESC;
