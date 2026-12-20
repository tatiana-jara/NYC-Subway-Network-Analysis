SELECT r.route_id,
       r.route_long_name AS route_name,
       COUNT(*) FILTER (
                        WHERE t.service_id = 'Weekday') AS weekday_trips,
       COUNT(*) FILTER (
                        WHERE t.service_id = 'Saturday') AS saturday_trips,
       COUNT(*) FILTER (
                        WHERE t.service_id = 'Sunday') AS sunday_trips,
       COUNT(*) AS total_scheduled_trips
FROM static_trips t
INNER JOIN static_routes r ON t.route_id = r.route_id
GROUP BY r.route_id,
         r.route_long_name
ORDER BY weekday_trips DESC,
         r.route_id;
