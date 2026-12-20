WITH station_headways AS
  (SELECT s.stop_id,
          t.route_id,
          t.direction_id,
          t.trip_uid,
          s.departure_time,
          LAG(s.departure_time) OVER (PARTITION BY s.stop_id, t.route_id, t.direction_id
                                      ORDER BY s.departure_time, t.trip_uid) AS previous_departure_time
   FROM stop_times s
   INNER JOIN trips t ON s.trip_uid = t.trip_uid
   WHERE s.departure_time IS NOT NULL
     AND s.stop_id IS NOT NULL
     AND t.route_id IS NOT NULL
     AND t.direction_id IS NOT NULL)
SELECT stop_id,
       route_id,
       direction_id,
       trip_uid,
       TO_TIMESTAMP(departure_time) AT TIME ZONE 'UTC' AS departure_timestamp,
       TO_TIMESTAMP(previous_departure_time) AT TIME ZONE 'UTC' AS previous_departure_timestamp,
       ROUND((departure_time - previous_departure_time) / 60.0, 2) AS headway_minutes
FROM station_headways
WHERE previous_departure_time IS NOT NULL
ORDER BY stop_id,
         route_id,
         direction_id,
         departure_time,
         trip_uid;
