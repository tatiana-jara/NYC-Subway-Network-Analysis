WITH scheduled_trips AS
  (SELECT trip_uid,
          route_id,
          direction_id,
          LEFT(trip_id, 6)::NUMERIC / 100 AS scheduled_minutes,
          (TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC')::DATE AS timestamp_date
   FROM trips
   WHERE LEFT(trip_id, 6) ~ '^[0-9]{6}$')
SELECT timestamp_date,
       COUNT(*) AS total_trips,
       COUNT(CASE
                 WHEN scheduled_minutes < 1440 THEN 1
             END) AS regular_time_trips,
       COUNT(CASE
                 WHEN scheduled_minutes >= 1440 THEN 1
             END) AS extended_time_trips,
       MIN(scheduled_minutes) AS min_minutes,
       MAX(scheduled_minutes) AS max_minutes
FROM scheduled_trips
GROUP BY timestamp_date
ORDER BY timestamp_date;
