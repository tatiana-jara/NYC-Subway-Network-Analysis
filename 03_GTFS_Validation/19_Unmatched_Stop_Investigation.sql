SELECT s.stop_id,
       COUNT(*) AS total_stop_records,
       COUNT(DISTINCT s.trip_uid) AS affected_trips,
       COUNT(DISTINCT t.route_id) AS affected_routes,
       STRING_AGG(DISTINCT t.route_id, ', '
                  ORDER BY t.route_id) AS route_ids
FROM stop_times s
INNER JOIN trips t ON s.trip_uid = t.trip_uid
LEFT JOIN static_stops st ON s.stop_id = st.stop_id
WHERE st.stop_id IS NULL
  AND s.stop_id IS NOT NULL
GROUP BY s.stop_id
ORDER BY total_stop_records DESC,
         s.stop_id;
