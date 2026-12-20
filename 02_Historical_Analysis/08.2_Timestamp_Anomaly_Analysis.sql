WITH timestamp_check AS
  (SELECT trip_uid,
          trip_id,
          route_id,
          start_time,
          TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC' AS utc_time,
          TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York' AS nyc_time,
          LEFT(trip_id, 6)::NUMERIC * 0.6 AS encoded_seconds
   FROM trips
   WHERE LEFT(trip_id, 6) ~ '^[0-9]{6}$')
SELECT trip_uid,
       trip_id,
       route_id,
       utc_time,
       nyc_time,
       MOD(encoded_seconds, 86400) AS encoded_seconds_of_day,
       EXTRACT(EPOCH
               FROM utc_time::TIME) AS utc_seconds_of_day,
       EXTRACT(EPOCH
               FROM utc_time::TIME) - MOD(encoded_seconds, 86400) AS difference_seconds
FROM timestamp_check
WHERE MOD(encoded_seconds, 86400) <> EXTRACT(EPOCH
                                             FROM utc_time::TIME)
  AND MOD(encoded_seconds, 86400) <> EXTRACT(EPOCH
                                             FROM nyc_time::TIME)
ORDER BY difference_seconds;
