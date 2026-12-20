SELECT trip_uid,
       trip_id,
       route_id,
       start_time,
       TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC' AS start_time_utc,
       TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York' AS start_time_nyc,
       LEFT(trip_id, 6) AS encoded_start_time
FROM trips
ORDER BY start_time
LIMIT 30;
