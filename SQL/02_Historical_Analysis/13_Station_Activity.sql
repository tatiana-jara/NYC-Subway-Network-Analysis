SELECT s.stop_id,
       COUNT(*) AS total_departure_records,
       COUNT(DISTINCT t.trip_uid) AS total_trips,
       COUNT(DISTINCT t.route_id) AS total_routes
FROM stop_times s
INNER JOIN trips t ON s.trip_uid = t.trip_uid
WHERE s.departure_time IS NOT NULL
  AND s.stop_id IS NOT NULL
GROUP BY s.stop_id
ORDER BY total_departure_records DESC,
         s.stop_id;
