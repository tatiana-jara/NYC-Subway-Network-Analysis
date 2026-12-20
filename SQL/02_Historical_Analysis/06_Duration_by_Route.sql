WITH trip_durations AS
  (SELECT t.route_id,
          t.trip_uid,
          (MAX(s.arrival_time) - MIN(s.departure_time)) / 60.0 AS duration_minutes
   FROM trips t
   INNER JOIN stop_times s ON t.trip_uid = s.trip_uid
   GROUP BY t.route_id,
            t.trip_uid
   HAVING MAX(s.arrival_time) - MIN(s.departure_time) > 0)
SELECT route_id,
       COUNT(*) AS valid_trips,
       ROUND(AVG(duration_minutes), 2) AS avg_duration,
       ROUND(MIN(duration_minutes), 2) AS min_duration,
       ROUND(MAX(duration_minutes), 2) AS max_duration
FROM trip_durations
GROUP BY route_id
ORDER BY avg_duration DESC;
