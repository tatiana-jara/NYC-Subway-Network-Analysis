WITH timestamp_check AS
  (SELECT trip_uid,
          route_id,
          TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC' AS utc_time,
          TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York' AS nyc_time,
          CASE
              WHEN LEFT(trip_id, 6) ~ '^[0-9]{6}$' THEN LEFT(trip_id, 6)::NUMERIC * 0.6
          END AS encoded_seconds
   FROM trips)
SELECT CASE
           WHEN encoded_seconds IS NULL
                OR utc_time IS NULL THEN 'Unavailable'
           WHEN MOD(encoded_seconds, 86400) = EXTRACT(EPOCH
                                                      FROM utc_time::TIME) THEN 'Matches UTC'
           WHEN MOD(encoded_seconds, 86400) = EXTRACT(EPOCH
                                                      FROM nyc_time::TIME) THEN 'Matches NYC'
           ELSE 'Other'
       END AS validation_result,
       COUNT(*) AS total_trips
FROM timestamp_check
GROUP BY validation_result
ORDER BY total_trips DESC;
