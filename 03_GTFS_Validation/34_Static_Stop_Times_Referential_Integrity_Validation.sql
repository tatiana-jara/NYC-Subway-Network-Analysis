SELECT COUNT(*) AS total_stop_time_records,
       COUNT(t.trip_id) AS matched_trip_records,
       COUNT(*) FILTER (
                        WHERE t.trip_id IS NULL) AS unmatched_trip_records,
       COUNT(s.stop_id) AS matched_stop_records,
       COUNT(*) FILTER (
                        WHERE s.stop_id IS NULL) AS unmatched_stop_records,
       COUNT(*) FILTER (
                        WHERE t.trip_id IS NOT NULL
                          AND s.stop_id IS NOT NULL) AS fully_matched_records,
       ROUND(100.0 * COUNT(*) FILTER (
                                      WHERE t.trip_id IS NOT NULL
                                        AND s.stop_id IS NOT NULL) / NULLIF(COUNT(*), 0), 4) AS integrity_percentage
FROM static_stop_times st
LEFT JOIN static_trips t ON st.trip_id = t.trip_id
LEFT JOIN static_stops s ON st.stop_id = s.stop_id;
