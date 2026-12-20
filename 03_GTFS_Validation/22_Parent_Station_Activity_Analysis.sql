SELECT p.stop_id AS station_id,
       p.stop_name AS station_name,
       p.stop_lat,
       p.stop_lon,
       COUNT(DISTINCT s.stop_id) AS total_directional_stops,
       COUNT(*) AS total_departure_records,
       COUNT(DISTINCT t.trip_uid) AS total_trips,
       COUNT(DISTINCT t.route_id) AS total_routes,
       STRING_AGG(DISTINCT t.route_id, ', '
                  ORDER BY t.route_id) AS route_ids
FROM stop_times s
INNER JOIN trips t ON s.trip_uid = t.trip_uid
INNER JOIN static_stops st ON s.stop_id = st.stop_id
INNER JOIN static_stops p ON st.parent_station = p.stop_id
WHERE s.departure_time IS NOT NULL
  AND p.location_type = 1
GROUP BY p.stop_id,
         p.stop_name,
         p.stop_lat,
         p.stop_lon
ORDER BY total_departure_records DESC,
         station_id;
