WITH trip_headways AS
  (SELECT trip_uid,
          route_id,
          direction_id,
          start_time,
          LAG(start_time) OVER (PARTITION BY route_id, direction_id
                                ORDER BY start_time, trip_uid) AS previous_start_time
   FROM trips
   WHERE start_time IS NOT NULL
     AND direction_id IS NOT NULL)
SELECT route_id,
       direction_id,
       trip_uid,
       TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC' AS scheduled_start,
       TO_TIMESTAMP(previous_start_time) AT TIME ZONE 'UTC' AS previous_scheduled_start,
       ROUND((start_time - previous_start_time) / 60.0, 2) AS headway_minutes
FROM trip_headways
WHERE previous_start_time IS NOT NULL
ORDER BY route_id,
         direction_id,
         start_time,
         trip_uid;
