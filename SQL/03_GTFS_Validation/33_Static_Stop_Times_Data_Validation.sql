SELECT COUNT(*) AS total_stop_time_records,
       COUNT(DISTINCT trip_id) AS total_unique_trips,
       COUNT(DISTINCT stop_id) AS total_unique_stops,
       COUNT(DISTINCT (trip_id, stop_sequence)) AS unique_trip_stop_sequences,
       COUNT(*) FILTER (
                        WHERE arrival_time IS NULL
                          OR arrival_time = '') AS missing_arrival_times,
       COUNT(*) FILTER (
                        WHERE departure_time IS NULL
                          OR departure_time = '') AS missing_departure_times,
       COUNT(*) FILTER (
                        WHERE stop_sequence < 0) AS invalid_stop_sequences,
       MIN(stop_sequence) AS minimum_stop_sequence,
       MAX(stop_sequence) AS maximum_stop_sequence,
       COUNT(*) FILTER (
                        WHERE arrival_time::INTERVAL >= INTERVAL '24 hours') AS extended_arrival_times,
       COUNT(*) FILTER (
                        WHERE departure_time::INTERVAL >= INTERVAL '24 hours') AS extended_departure_times
FROM static_stop_times;
