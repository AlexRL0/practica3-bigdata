WITH navegacion AS (
 SELECT
 usuario,
 pagina AS origen,
 LEAD(pagina) OVER (
 PARTITION BY usuario
 ORDER BY "timestamp"
 ) AS destino
 FROM clickstream_db.clickstream_events
)
SELECT
 origen,
 destino,
 COUNT(*) AS frecuencia
FROM navegacion
WHERE destino IS NOT NULL
 AND origen <> destino
GROUP BY origen, destino
ORDER BY frecuencia DESC, origen, destino;
