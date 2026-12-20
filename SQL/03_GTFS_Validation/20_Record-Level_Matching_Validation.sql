SELECT COUNT(*) AS total_stop_records,
       COUNT(st.stop_id) AS matched_records,
       COUNT(*) FILTER (
                        WHERE st.stop_id IS NULL) AS unmatched_records,
       ROUND(100.0 * COUNT(st.stop_id) / NULLIF(COUNT(*), 0), 4) AS matching_percentage,
       ROUND(100.0 * COUNT(*) FILTER (
                                      WHERE st.stop_id IS NULL) / NULLIF(COUNT(*), 0), 4) AS unmatched_percentage
FROM stop_times s
LEFT JOIN static_stops st ON s.stop_id = st.stop_id;
