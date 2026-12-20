-- Transfer type analysis
SELECT
    transfer_type,
    CASE transfer_type
        WHEN 0 THEN 'Recommended Transfer'
        WHEN 1 THEN 'Timed Transfer'
        WHEN 2 THEN 'Minimum Transfer Time Required'
        WHEN 3 THEN 'Transfer Not Possible'
        WHEN 4 THEN 'In-seat Transfer Allowed'
        WHEN 5 THEN 'In-seat Transfer Not Allowed'
        ELSE 'Unknown Transfer Type'
    END AS transfer_description,
    COUNT(*) AS total_transfers,
    COUNT(*) FILTER ( WHERE from_stop_id = to_stop_id ) AS same_station_transfers,
    COUNT(*) FILTER ( WHERE from_stop_id <> to_stop_id ) AS different_station_transfers,
    COUNT(*) FILTER ( WHERE min_transfer_time = 0 ) AS zero_transfer_times,
    COUNT(*) FILTER ( WHERE min_transfer_time > 0 ) AS positive_transfer_times,
    MIN(min_transfer_time) AS minimum_transfer_seconds,
    MAX(min_transfer_time) AS maximum_transfer_seconds,
    ROUND(AVG(min_transfer_time), 2) AS average_transfer_seconds,
    ROUND(AVG(min_transfer_time) / 60.0, 2) AS average_transfer_minutes,
    ROUND(
        100.0 * COUNT(*)
        / NULLIF((SELECT COUNT(*) FROM static_transfers), 0), 2 ) AS percentage
FROM static_transfers
GROUP BY transfer_type
ORDER BY transfer_type;
