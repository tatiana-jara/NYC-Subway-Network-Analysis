SELECT COUNT(*) AS total_static_trips,
       COUNT(DISTINCT trip_id) AS unique_trip_ids,
       COUNT(DISTINCT route_id) AS total_routes,
       COUNT(DISTINCT service_id) AS total_service_types,
       COUNT(*) FILTER (
                        WHERE service_id = 'Weekday') AS weekday_trips,
       COUNT(*) FILTER (
                        WHERE service_id = 'Saturday') AS saturday_trips,
       COUNT(*) FILTER (
                        WHERE service_id = 'Sunday') AS sunday_trips,
       COUNT(*) FILTER (
                        WHERE direction_id = 0) AS direction_0_trips,
       COUNT(*) FILTER (
                        WHERE direction_id = 1) AS direction_1_trips,
       COUNT(*) FILTER (
                        WHERE direction_id IS NULL
                          OR direction_id NOT IN (0, 1)) AS invalid_directions
FROM static_trips;
