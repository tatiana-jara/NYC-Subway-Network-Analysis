SELECT t.route_id,
       t.trip_uid,
       MIN(s.departure_time) AS first_departure,
       MAX(s.arrival_time) AS last_arrival,
       ROUND((MAX(s.arrival_time) - MIN(s.departure_time)) / 60.0, 2) AS trip_duration_minutes,
       COUNT(*) AS total_stop_records
FROM trips t
INNER JOIN stop_times s ON t.trip_uid = s.trip_uid
GROUP BY t.route_id,
         t.trip_uid
HAVING MAX(s.arrival_time) - MIN(s.departure_time) <= 0
ORDER BY trip_duration_minutes;
