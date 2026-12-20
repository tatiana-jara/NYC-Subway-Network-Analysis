WITH target_date AS (
    SELECT DATE '2026-11-17' AS analysis_date
),

regular_services AS (
    SELECT c.service_id
    FROM static_calendar c
    CROSS JOIN target_date d

    WHERE d.analysis_date
        BETWEEN c.start_date AND c.end_date

    AND CASE EXTRACT(ISODOW FROM d.analysis_date)
        WHEN 1 THEN c.monday
        WHEN 2 THEN c.tuesday
        WHEN 3 THEN c.wednesday
        WHEN 4 THEN c.thursday
        WHEN 5 THEN c.friday
        WHEN 6 THEN c.saturday
        WHEN 7 THEN c.sunday
    END = 1
),

active_services AS (
    (
        SELECT service_id FROM regular_services

        UNION

        SELECT e.service_id
        FROM static_calendar_dates e
        CROSS JOIN target_date d
        WHERE e.date = d.analysis_date
          AND e.exception_type = 1
    )

    EXCEPT

    SELECT e.service_id
    FROM static_calendar_dates e
    CROSS JOIN target_date d
    WHERE e.date = d.analysis_date
      AND e.exception_type = 2
)

SELECT d.analysis_date, t.service_id,
    COUNT(DISTINCT t.route_id) AS total_active_routes,
    COUNT(DISTINCT t.trip_id) AS total_active_trips,
    COUNT(DISTINCT st.stop_id) AS total_active_stops,
    COUNT(*) AS total_stop_records,
    COUNT(*) - COUNT(DISTINCT t.trip_id) AS total_stop_connections
FROM static_stop_times st
INNER JOIN static_trips t ON st.trip_id = t.trip_id
INNER JOIN active_services a ON t.service_id = a.service_id
CROSS JOIN target_date d
GROUP BY d.analysis_date, t.service_id
ORDER BY t.service_id;
