WITH trip_headways AS
  (SELECT route_id,
          direction_id,
          start_time,
          LAG(start_time) OVER (PARTITION BY route_id, direction_id
                                ORDER BY start_time, trip_uid) AS previous_start_time
   FROM trips
   WHERE start_time IS NOT NULL
     AND direction_id IS NOT NULL),
     headway_values AS
  (SELECT route_id,
          direction_id,
          (start_time - previous_start_time) / 60.0 AS headway_minutes
   FROM trip_headways
   WHERE previous_start_time IS NOT NULL)
SELECT route_id,
       direction_id,
       COUNT(*) AS total_headways,
       ROUND(AVG(headway_minutes), 2) AS avg_headway,
       ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (
                                                ORDER BY headway_minutes)::NUMERIC, 2) AS median_headway,
       ROUND(STDDEV_SAMP(headway_minutes), 2) AS std_dev,
       ROUND(MIN(headway_minutes), 2) AS min_headway,
       ROUND(MAX(headway_minutes), 2) AS max_headway,
       ROUND(STDDEV_SAMP(headway_minutes) / NULLIF(AVG(headway_minutes), 0), 4) AS coefficient_of_variation,
       COUNT(*) FILTER (
                        WHERE headway_minutes = 0) AS zero_headways,
       COUNT(*) FILTER (
                        WHERE headway_minutes > 60) AS long_headways
FROM headway_values
GROUP BY route_id,
         direction_id
ORDER BY route_id,
         direction_id;
