WITH realtime_stops AS
  (SELECT DISTINCT stop_id
   FROM stop_times
   WHERE stop_id IS NOT NULL)
SELECT COUNT(*) AS total_realtime_stops,
       COUNT(s.stop_id) AS matched_stops,
       COUNT(*) FILTER (
                        WHERE s.stop_id IS NULL) AS unmatched_stops,
       ROUND(100.0 * COUNT(s.stop_id) / NULLIF(COUNT(*), 0), 2) AS matching_percentage
FROM realtime_stops r
LEFT JOIN static_stops s ON r.stop_id = s.stop_id;
