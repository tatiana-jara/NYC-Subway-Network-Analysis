SELECT location_type,
       CASE
           WHEN location_type = 0 THEN 'Stop / Platform'
           WHEN location_type = 1 THEN 'Parent Station'
           WHEN location_type = 2 THEN 'Entrance / Exit'
           WHEN location_type = 3 THEN 'Generic Node'
           WHEN location_type = 4 THEN 'Boarding Area'
           WHEN location_type IS NULL THEN 'Stop / Platform (default)'
           ELSE 'Unknown'
       END AS location_description,
       COUNT(*) AS total_locations,
       ROUND(100.0 * COUNT(*) /
               (SELECT COUNT(*)
                FROM static_stops), 2) AS percentage
FROM static_stops
GROUP BY location_type
ORDER BY location_type;
