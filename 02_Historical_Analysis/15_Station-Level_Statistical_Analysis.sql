-- Reconstructed coefficient of variation from the route analysis.
WITH station_headways AS
  (SELECT s.stop_id,
          t.route_id,
          t.direction_id,
          s.departure_time,
          LAG(s.departure_time) OVER (PARTITION BY s.stop_id, t.route_id, t.direction_id
                                      ORDER BY s.departure_time, t.trip_uid) AS previous_departure_time
   FROM stop_times s
   INNER JOIN trips t ON s.trip_uid = t.trip_uid
   WHERE s.departure_time IS NOT NULL
     AND s.stop_id IS NOT NULL
     AND t.route_id IS NOT NULL
     AND t.direction_id IS NOT NULL),
     headway_values AS
  (SELECT stop_id,
          route_id,
          direction_id,
          (departure_time - previous_departure_time) / 60.0 AS headway_minutes
   FROM station_headways
   WHERE previous_departure_time IS NOT NULL)
SELECT stop_id,
       route_id,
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
                        WHERE headway_minutes > 60) AS long_headways,
       COUNT(*) FILTER (
                        WHERE headway_minutes >= 1440) AS extreme_headways
FROM headway_values
GROUP BY stop_id,
         route_id,
         direction_id
ORDER BY stop_id,
         route_id,
         direction_id;
