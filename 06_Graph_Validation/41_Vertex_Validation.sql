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
),

vertices AS (
    SELECT DISTINCT
        CONCAT(st.stop_id, '_', t.route_id)
            AS vertex_id,

        st.stop_id,
        t.route_id,
        s.stop_name,
        s.parent_station,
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
)

SELECT
    COUNT(*) AS total_vertices,
    COUNT(DISTINCT v.vertex_id) AS unique_vertex_ids,
    COUNT(*) - COUNT(DISTINCT v.vertex_id) AS duplicate_vertex_ids,
    COUNT(DISTINCT v.stop_id) AS unique_directional_stops,
    COUNT(DISTINCT v.route_id) AS unique_routes,
    COUNT(DISTINCT v.parent_station) AS unique_parent_stations,
    COUNT(*) FILTER (WHERE v.latitude IS NULL OR v.longitude IS NULL) AS missing_coordinates,
    COUNT(*) FILTER (WHERE v.latitude NOT BETWEEN -90 AND 90
        OR v.longitude NOT BETWEEN -180 AND 180) AS invalid_coordinates,
    COUNT(*) FILTER (WHERE p.stop_id IS NULL OR p.location_type IS DISTINCT FROM 1) AS invalid_parent_stations,
    COUNT(*) FILTER (WHERE v.stop_name IS NULL OR TRIM(v.stop_name) = '') AS missing_stop_names,
    COUNT(*) FILTER (WHERE v.route_color IS NULL OR v.route_color !~ '^[0-9A-Fa-f]{6}$') AS invalid_route_colors
FROM vertices v
LEFT JOIN static_stops p ON v.parent_station = p.stop_id;
