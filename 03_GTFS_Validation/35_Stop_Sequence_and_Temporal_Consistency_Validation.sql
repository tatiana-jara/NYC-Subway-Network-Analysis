WITH ordered_stops AS
  (SELECT trip_id,
          stop_id,
          stop_sequence,
          NULLIF(arrival_time, '')::INTERVAL AS arrival_interval,
          NULLIF(departure_time, '')::INTERVAL AS departure_interval,
          LAG(stop_sequence) OVER (PARTITION BY trip_id
                                   ORDER BY stop_sequence) AS previous_sequence,
          LAG(NULLIF(departure_time, '')::INTERVAL) OVER (PARTITION BY trip_id
                                                          ORDER BY stop_sequence) AS previous_departure
   FROM static_stop_times)
SELECT COUNT(*) AS total_stop_records,
       COUNT(DISTINCT trip_id) AS total_trips,
       COUNT(previous_sequence) AS total_stop_connections,
       COUNT(*) FILTER (
                        WHERE previous_sequence IS NOT NULL
                          AND stop_sequence - previous_sequence > 1) AS sequence_gaps,
       COUNT(*) FILTER (
                        WHERE departure_interval < arrival_interval) AS negative_dwell_times,
       COUNT(*) FILTER (
                        WHERE arrival_interval < previous_departure) AS negative_travel_times,
       COUNT(*) FILTER (
                        WHERE arrival_interval = previous_departure) AS zero_travel_times,
       COUNT(*) FILTER (
                        WHERE arrival_interval > previous_departure) AS positive_travel_times,
       COUNT(*) FILTER (
                        WHERE previous_sequence IS NOT NULL
                          AND (arrival_interval IS NULL
                               OR previous_departure IS NULL)) AS missing_connection_times
FROM ordered_stops;
