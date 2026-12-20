WITH scheduled_trips AS
  (SELECT trip_uid,
          route_id,
          direction_id,
          LEFT(trip_id, 6)::NUMERIC / 100 AS scheduled_minutes
   FROM trips
   WHERE LEFT(trip_id, 6) ~ '^[0-9]{6}$'
     AND direction_id IS NOT NULL),
     trip_headways AS
  (SELECT trip_uid,
          route_id,
          direction_id,
          scheduled_minutes,
          LAG(scheduled_minutes) OVER (PARTITION BY route_id, direction_id
                                       ORDER BY scheduled_minutes, trip_uid) AS previous_trip_minutes
   FROM scheduled_trips)
SELECT route_id,
       direction_id,
       trip_uid,
       scheduled_minutes,
       previous_trip_minutes,
       ROUND(scheduled_minutes - previous_trip_minutes, 2) AS headway_minutes
FROM trip_headways
WHERE previous_trip_minutes IS NOT NULL
ORDER BY route_id,
         direction_id,
         scheduled_minutes,
         trip_uid;
