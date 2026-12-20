WITH hourly_distribution AS
  (SELECT EXTRACT(HOUR
                  FROM TO_TIMESTAMP(start_time) AT TIME ZONE 'UTC') AS utc_hour,
          EXTRACT(HOUR
                  FROM TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York') AS nyc_hour
   FROM trips)
SELECT h.hour_of_day,

  (SELECT COUNT(*)
   FROM hourly_distribution
   WHERE utc_hour = h.hour_of_day) AS total_trips_utc,

  (SELECT COUNT(*)
   FROM hourly_distribution
   WHERE nyc_hour = h.hour_of_day) AS total_trips_nyc
FROM GENERATE_SERIES(0, 23) AS h(hour_of_day)
ORDER BY h.hour_of_day;
