-- NYC Subway Network Analysis | PostgreSQL | December 12, 2026
-- Requires populated static_transfers and static_stops tables.
-- Transfer counts and time checks
SELECT
    COUNT(*) AS total_transfers,
    COUNT(DISTINCT from_stop_id) AS unique_origin_stations,
    COUNT(DISTINCT to_stop_id) AS unique_destination_stations,
    COUNT(DISTINCT (from_stop_id, to_stop_id)) AS unique_transfer_pairs,
    COUNT(DISTINCT transfer_type) AS unique_transfer_types,
    COUNT(*) FILTER ( WHERE from_stop_id = to_stop_id ) AS same_station_transfers,
    COUNT(*) FILTER ( WHERE from_stop_id <> to_stop_id ) AS different_station_transfers,
    COUNT(*) FILTER ( WHERE min_transfer_time IS NULL ) AS missing_transfer_times,
    COUNT(*) FILTER ( WHERE min_transfer_time < 0 ) AS negative_transfer_times,
    COUNT(*) FILTER ( WHERE min_transfer_time = 0 ) AS zero_transfer_times,
    MIN(min_transfer_time) AS minimum_transfer_seconds,
    MAX(min_transfer_time) AS maximum_transfer_seconds,
    ROUND(AVG(min_transfer_time), 2) AS average_transfer_seconds
FROM static_transfers;

