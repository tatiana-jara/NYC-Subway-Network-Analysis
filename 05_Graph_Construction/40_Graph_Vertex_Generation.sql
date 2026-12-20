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

SELECT DISTINCT
        CONCAT(st.stop_id, '_', t.route_id)
            AS vertex_id,

        st.stop_id,
        s.stop_name,
        s.parent_station,
        t.route_id,
        r.route_long_name AS route_name,
        s.stop_lat AS latitude,
        s.stop_lon AS longitude,
        r.route_color

    FROM static_stop_times st

    INNER JOIN static_trips t
        ON st.trip_id = t.trip_id

    INNER JOIN active_services a
        ON t.service_id = a.service_id

    INNER JOIN static_stops s
        ON st.stop_id = s.stop_id

    INNER JOIN static_routes r
        ON t.route_id = r.route_id
ORDER BY st.stop_id, t.route_id;
