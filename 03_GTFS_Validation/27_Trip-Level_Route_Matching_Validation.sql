SELECT COUNT(*) AS total_trips,
       COUNT(r.route_id) AS matched_trips,
       COUNT(*) FILTER (
                        WHERE r.route_id IS NULL) AS unmatched_trips,
       ROUND(100.0 * COUNT(r.route_id) / NULLIF(COUNT(*), 0), 4) AS matching_percentage,
       ROUND(100.0 * COUNT(*) FILTER (
                                      WHERE r.route_id IS NULL) / NULLIF(COUNT(*), 0), 4) AS unmatched_percentage
FROM trips t
LEFT JOIN static_routes r ON t.route_id = r.route_id;
