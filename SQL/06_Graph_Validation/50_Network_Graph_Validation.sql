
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

ordered_stops AS (
    SELECT
        t.trip_id,
        t.route_id,
        st.stop_id,
        st.stop_sequence,
        st.departure_time,

        LEAD(st.stop_id) OVER (
            PARTITION BY t.trip_id
            ORDER BY st.stop_sequence
        ) AS next_stop_id,

        LEAD(st.arrival_time) OVER (
            PARTITION BY t.trip_id
            ORDER BY st.stop_sequence
        ) AS next_arrival_time

    FROM static_stop_times st

    INNER JOIN static_trips t
        ON st.trip_id = t.trip_id

    INNER JOIN active_services a
        ON t.service_id = a.service_id
),

travel_edges AS (
    SELECT
        CONCAT(stop_id, '_', route_id)
            AS from_vertex_id,

        CONCAT(next_stop_id, '_', route_id)
            AS to_vertex_id,

        ROUND(
            AVG(
                EXTRACT(
                    EPOCH FROM (
                        NULLIF(next_arrival_time, '')::INTERVAL
                        - NULLIF(departure_time, '')::INTERVAL
                    )
                )
            ), 2
        ) AS weight_seconds,

        'Travel' AS edge_type

    FROM ordered_stops

    WHERE next_stop_id IS NOT NULL

    GROUP BY
        stop_id,
        next_stop_id,
        route_id
),

transfer_edges AS (
    SELECT DISTINCT
        origin.vertex_id AS from_vertex_id,

        destination.vertex_id AS to_vertex_id,

        tr.min_transfer_time::NUMERIC
            AS weight_seconds,

        'Transfer' AS edge_type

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

graph_edges AS (
    SELECT * FROM travel_edges

    UNION ALL

    SELECT * FROM transfer_edges
),

in_degrees AS (
    SELECT
        to_vertex_id AS vertex_id,
        COUNT(*) AS in_degree

    FROM graph_edges

    GROUP BY to_vertex_id
),

out_degrees AS (
    SELECT
        from_vertex_id AS vertex_id,
        COUNT(*) AS out_degree

    FROM graph_edges

    GROUP BY from_vertex_id
),

vertex_degrees AS (
    SELECT
        v.vertex_id,

        COALESCE(i.in_degree, 0)
            AS in_degree,

        COALESCE(o.out_degree, 0)
            AS out_degree

    FROM vertices v

    LEFT JOIN in_degrees i
        ON v.vertex_id = i.vertex_id

    LEFT JOIN out_degrees o
        ON v.vertex_id = o.vertex_id
),

vertex_statistics AS (
    SELECT
        COUNT(*) AS total_vertices,

        COUNT(DISTINCT stop_id)
            AS total_directional_stops,

        COUNT(DISTINCT parent_station)
            AS total_parent_stations,

        COUNT(DISTINCT route_id)
            AS total_routes

    FROM vertices
),

edge_statistics AS (
    SELECT
        COUNT(*) AS total_edges,

        COUNT(DISTINCT (
            from_vertex_id, to_vertex_id
        )) AS unique_directed_edges,

        COUNT(*) FILTER (
            WHERE edge_type = 'Travel'
        ) AS travel_edges,

        COUNT(*) FILTER (
            WHERE edge_type = 'Transfer'
        ) AS transfer_edges,

        COUNT(*) FILTER (
            WHERE weight_seconds = 0
        ) AS zero_weight_edges,

        COUNT(*) FILTER (
            WHERE weight_seconds < 0
        ) AS negative_weight_edges,

        MIN(weight_seconds)
            AS minimum_weight_seconds,

        MAX(weight_seconds)
            AS maximum_weight_seconds,

        ROUND(AVG(weight_seconds), 2)
            AS average_weight_seconds

    FROM graph_edges
),

degree_statistics AS (
    SELECT
        ROUND(AVG(in_degree), 4)
            AS average_in_degree,

        ROUND(AVG(out_degree), 4)
            AS average_out_degree,

        ROUND(AVG(in_degree + out_degree), 4)
            AS average_total_degree,

        MAX(in_degree)
            AS maximum_in_degree,

        MAX(out_degree)
            AS maximum_out_degree,

        MAX(in_degree + out_degree)
            AS maximum_total_degree,

        COUNT(*) FILTER (
            WHERE in_degree = 0
              AND out_degree = 0
        ) AS isolated_vertices,

        COUNT(*) FILTER (
            WHERE in_degree = 0
              AND out_degree > 0
        ) AS source_vertices,

        COUNT(*) FILTER (
            WHERE out_degree = 0
              AND in_degree > 0
        ) AS sink_vertices

    FROM vertex_degrees
)

SELECT
    v.total_vertices,
    v.total_directional_stops,
    v.total_parent_stations,
    v.total_routes,

    e.total_edges,
    e.unique_directed_edges,
    e.travel_edges,
    e.transfer_edges,
    e.zero_weight_edges,
    e.negative_weight_edges,

    v.total_vertices * (v.total_vertices - 1)
        AS maximum_possible_edges,

    ROUND(
        e.unique_directed_edges::NUMERIC /
        NULLIF(
            v.total_vertices * (v.total_vertices - 1),
            0
        ), 8
    ) AS graph_density,

    ROUND(
        e.unique_directed_edges * 100.0 /
        NULLIF(
            v.total_vertices * (v.total_vertices - 1),
            0
        ), 4
    ) AS graph_density_percentage,

    d.average_in_degree,
    d.average_out_degree,
    d.average_total_degree,
    d.maximum_in_degree,
    d.maximum_out_degree,
    d.maximum_total_degree,
    d.isolated_vertices,
    d.source_vertices,
    d.sink_vertices,

    e.minimum_weight_seconds,
    e.maximum_weight_seconds,
    e.average_weight_seconds

FROM vertex_statistics v

CROSS JOIN edge_statistics e

CROSS JOIN degree_statistics d;
