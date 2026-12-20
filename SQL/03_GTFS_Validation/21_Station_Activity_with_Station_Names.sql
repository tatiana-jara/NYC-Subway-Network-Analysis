SELECT s.stop_id,
       COALESCE(st.stop_name, 'Unknown') AS station_name,
       st.parent_station,
       st.stop_lat,
       st.stop_lon,
       COUNT(*) AS total_departure_records,
       COUNT(DISTINCT t.trip_uid) AS total_trips,
       COUNT(DISTINCT t.route_id) AS total_routes,
       STRING_AGG(DISTINCT t.route_id, ', '
                  ORDER BY t.route_id) AS route_ids,
       CASE
           WHEN st.stop_id IS NOT NULL THEN 'Matched'
           ELSE 'Unmatched'
       END AS matching_status
FROM stop_times s
INNER JOIN trips t ON s.trip_uid = t.trip_uid
LEFT JOIN static_stops st ON s.stop_id = st.stop_id
WHERE s.departure_time IS NOT NULL
  AND s.stop_id IS NOT NULL
GROUP BY s.stop_id,
         st.stop_id,
         st.stop_name,
         st.parent_station,
         st.stop_lat,
         st.stop_lon
ORDER BY total_departure_records DESC,
         s.stop_id;
