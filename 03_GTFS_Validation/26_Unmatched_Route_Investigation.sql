SELECT t.route_id,
       COUNT(DISTINCT t.trip_uid) AS affected_trips,
       COUNT(s.stop_time_id) AS affected_stop_records,
       COUNT(DISTINCT s.stop_id) AS affected_stop_ids,
       ROUND(100.0 * COUNT(DISTINCT t.trip_uid) / NULLIF(
                                                           (SELECT COUNT(*)
                                                            FROM trips), 0), 4) AS affected_trip_percentage
FROM trips t
LEFT JOIN static_routes r ON t.route_id = r.route_id
LEFT JOIN stop_times s ON t.trip_uid = s.trip_uid
WHERE r.route_id IS NULL
  AND t.route_id IS NOT NULL
GROUP BY t.route_id
ORDER BY affected_trips DESC;
