WITH realtime_routes AS
  (SELECT DISTINCT route_id
   FROM trips
   WHERE route_id IS NOT NULL)
SELECT COUNT(*) AS total_realtime_routes,
       COUNT(st.route_id) AS matched_routes,
       COUNT(*) FILTER (
                        WHERE st.route_id IS NULL) AS unmatched_routes,
       ROUND(100.0 * COUNT(st.route_id) / NULLIF(COUNT(*), 0), 2) AS matching_percentage
FROM realtime_routes r
LEFT JOIN static_routes st ON r.route_id = st.route_id;
