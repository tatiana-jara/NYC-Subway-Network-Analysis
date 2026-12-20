SELECT COUNT(*) AS total_routes,
       COUNT(DISTINCT route_id) AS unique_route_ids,
       COUNT(*) FILTER (
                        WHERE route_type = 1) AS subway_routes,
       COUNT(*) FILTER (
                        WHERE route_type = 2) AS railway_routes,
       COUNT(*) FILTER (
                        WHERE route_id IS NULL) AS missing_route_ids
FROM static_routes;
