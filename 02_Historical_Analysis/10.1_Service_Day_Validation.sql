WITH scheduled_trips AS
  (SELECT trip_uid,
          route_id,
          direction_id,
          LEFT(trip_id, 6)::NUMERIC / 100 AS scheduled_minutes
   FROM trips
   WHERE LEFT(trip_id, 6) ~ '^[0-9]{6}$')
SELECT CASE
           WHEN scheduled_minutes < 1440 THEN '00:00 - 23:59'
           WHEN scheduled_minutes < 2880 THEN '24:00 - 47:59'
           ELSE '48:00 or later'
       END AS service_time_range,
       COUNT(*) AS total_trips,
       MIN(scheduled_minutes) AS min_minutes,
       MAX(scheduled_minutes) AS max_minutes
FROM scheduled_trips
GROUP BY service_time_range
ORDER BY service_time_range;
