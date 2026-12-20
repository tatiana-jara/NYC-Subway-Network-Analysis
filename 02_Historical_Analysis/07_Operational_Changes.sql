SELECT route_id,
       COUNT(*) AS total_trips,
       SUM(num_schedule_changes) AS total_schedule_changes,
       SUM(num_schedule_rewrites) AS total_schedule_rewrites,
       COUNT(CASE
                 WHEN num_schedule_changes > 0
                      OR num_schedule_rewrites > 0 THEN 1
             END) AS affected_trips,
       ROUND(100.0 * COUNT(CASE
                               WHEN num_schedule_changes > 0
                                    OR num_schedule_rewrites > 0 THEN 1
                           END) / COUNT(*), 2) AS affected_percentage
FROM trips
GROUP BY route_id
ORDER BY affected_percentage DESC;
