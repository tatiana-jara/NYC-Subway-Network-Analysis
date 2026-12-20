-- Origin and destination references
SELECT
    COUNT(*) AS total_transfer_records,
    COUNT(o.stop_id) AS matched_origin_records,
    COUNT(*) FILTER ( WHERE o.stop_id IS NULL ) AS unmatched_origin_records,
    COUNT(d.stop_id) AS matched_destination_records,
    COUNT(*) FILTER ( WHERE d.stop_id IS NULL ) AS unmatched_destination_records,
    COUNT(*) FILTER ( WHERE o.stop_id IS NOT NULL AND d.stop_id IS NOT NULL ) AS fully_matched_records,
    ROUND(
        100.0 * COUNT(*) FILTER ( WHERE o.stop_id IS NOT NULL AND d.stop_id IS NOT NULL )
        / NULLIF(COUNT(*), 0), 4 ) AS integrity_percentage
FROM static_transfers t
LEFT JOIN static_stops o ON t.from_stop_id = o.stop_id
LEFT JOIN static_stops d ON t.to_stop_id = d.stop_id;

