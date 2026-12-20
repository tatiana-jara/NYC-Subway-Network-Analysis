SELECT COUNT(*) AS total_directional_stops,
       COUNT(*) FILTER (
                        WHERE p.location_type = 1) AS valid_parent_relationships,
       COUNT(*) FILTER (
                        WHERE NULLIF(s.parent_station, '') IS NULL) AS missing_parent_id,
       COUNT(*) FILTER (
                        WHERE NULLIF(s.parent_station, '') IS NOT NULL
                          AND p.stop_id IS NULL) AS parent_not_found,
       COUNT(*) FILTER (
                        WHERE p.stop_id IS NOT NULL
                          AND p.location_type IS DISTINCT
                          FROM 1) AS invalid_parent_type,
       ROUND(100.0 * COUNT(*) FILTER (
                                      WHERE p.location_type = 1) / NULLIF(COUNT(*), 0), 2) AS valid_relationship_percentage
FROM static_stops s
LEFT JOIN static_stops p ON s.parent_station = p.stop_id
WHERE COALESCE(s.location_type, 0) = 0;
