SELECT t.route_id,
       t.trip_uid,
       ROUND((MAX(s.arrival_time) - MIN(s.departure_time)) / 60.0, 2) AS trip_duration_minutes
FROM trips t
INNER JOIN stop_times s ON t.trip_uid = s.trip_uid
GROUP BY t.route_id,
         t.trip_uid
HAVING MAX(s.arrival_time) IS NOT NULL
AND MIN(s.departure_time) IS NOT NULL
ORDER BY trip_duration_minutes DESC;
