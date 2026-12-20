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
        s.parent_station,
        t.route_id

    FROM static_stop_times st

    INNER JOIN static_trips t
        ON st.trip_id = t.trip_id

    INNER JOIN active_services a
        ON t.service_id = a.service_id

    INNER JOIN static_stops s
        ON st.stop_id = s.stop_id

    INNER JOIN static_routes r
        ON t.route_id = r.route_id
),

transfer_edges AS (
    SELECT DISTINCT
    origin.vertex_id AS from_vertex_id,
    destination.vertex_id AS to_vertex_id,
    origin.parent_station AS from_parent_station,
    destination.parent_station AS to_parent_station,
    origin.route_id AS from_route_id,
    destination.route_id AS to_route_id,
    tr.transfer_type,
    tr.min_transfer_time AS weight_seconds,
    CASE WHEN origin.parent_station = destination.parent_station
        THEN 'Same Station' ELSE 'Different Station'
    END AS transfer_category
    FROM static_transfers tr

    INNER JOIN vertices origin
        ON tr.from_stop_id = origin.parent_station
        OR tr.from_stop_id = origin.stop_id

    INNER JOIN vertices destination
        ON tr.to_stop_id = destination.parent_station
        OR tr.to_stop_id = destination.stop_id

    WHERE origin.vertex_id <> destination.vertex_id
      AND tr.transfer_type = 2
      AND tr.min_transfer_time IS NOT NULL
      AND tr.min_transfer_time >= 0
),

transfer_vertices AS (
    SELECT from_vertex_id AS vertex_id FROM transfer_edges
    UNION
    SELECT to_vertex_id AS vertex_id FROM transfer_edges
)

SELECT
    COUNT(*) AS total_transfer_edges,
    COUNT(DISTINCT (e.from_vertex_id, e.to_vertex_id)) AS unique_directed_edges,
    COUNT(*) - COUNT(DISTINCT (e.from_vertex_id, e.to_vertex_id)) AS duplicate_edges,
    (SELECT COUNT(*) FROM transfer_vertices) AS total_transfer_vertices,
    COUNT(*) FILTER (WHERE origin.vertex_id IS NULL) AS invalid_origin_vertices,
    COUNT(*) FILTER (WHERE destination.vertex_id IS NULL) AS invalid_destination_vertices,
    COUNT(*) FILTER (WHERE e.from_vertex_id = e.to_vertex_id) AS self_loops,
    COUNT(*) FILTER (WHERE e.weight_seconds IS NULL) AS missing_weights,
    COUNT(*) FILTER (WHERE e.weight_seconds < 0) AS negative_weights,
    COUNT(*) FILTER (WHERE e.weight_seconds = 0) AS zero_weights,
    COUNT(*) FILTER (WHERE e.weight_seconds > 0) AS positive_weights,
    COUNT(*) FILTER (WHERE e.transfer_category = 'Same Station') AS same_station_transfers,
    COUNT(*) FILTER (WHERE e.transfer_category = 'Different Station') AS different_station_transfers,
    COUNT(*) FILTER (WHERE e.from_route_id = e.to_route_id) AS same_route_transfers,
    COUNT(*) FILTER (WHERE e.from_route_id <> e.to_route_id) AS different_route_transfers,
    COUNT(*) FILTER (WHERE e.transfer_type IS DISTINCT FROM 2) AS invalid_transfer_types,
    MIN(e.weight_seconds) AS minimum_transfer_seconds,
    MAX(e.weight_seconds) AS maximum_transfer_seconds,
    ROUND(AVG(e.weight_seconds), 2) AS average_transfer_seconds,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY e.weight_seconds)::NUMERIC, 2) AS median_transfer_seconds,
    ROUND(STDDEV_SAMP(e.weight_seconds), 2) AS standard_deviation_seconds
FROM transfer_edges e
LEFT JOIN vertices origin ON e.from_vertex_id = origin.vertex_id
LEFT JOIN vertices destination ON e.to_vertex_id = destination.vertex_id;
