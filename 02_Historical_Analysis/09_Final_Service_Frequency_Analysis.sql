WITH scheduled_trips AS
  (SELECT trip_uid,
          route_id,
          FLOOR(MOD(LEFT(trip_id, 6)::NUMERIC, 144000) / 6000)::INTEGER AS scheduled_hour
   FROM trips
   WHERE LEFT(trip_id, 6) ~ '^[0-9]{6}$')
SELECT scheduled_hour AS hour_of_day,
       COUNT(*) AS total_trips
FROM scheduled_trips
GROUP BY scheduled_hour
ORDER BY scheduled_hour;
