WITH RECURSIVE target_date AS (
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
),

ordered_stops AS (
    SELECT t.trip_id, t.route_id, st.stop_id,
        LEAD(st.stop_id) OVER (PARTITION BY t.trip_id ORDER BY st.stop_sequence) AS next_stop_id
    FROM static_stop_times st
    INNER JOIN static_trips t ON st.trip_id = t.trip_id
    INNER JOIN active_services a ON t.service_id = a.service_id
),

travel_edges AS (
    SELECT DISTINCT CONCAT(stop_id, '_', route_id) AS from_vertex_id,
        CONCAT(next_stop_id, '_', route_id) AS to_vertex_id
    FROM ordered_stops
    WHERE next_stop_id IS NOT NULL
),

transfer_edges AS (
    SELECT DISTINCT
    origin.vertex_id AS from_vertex_id,
    destination.vertex_id AS to_vertex_id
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
    UNION
    SELECT * FROM transfer_edges
),
undirected_edges AS (
    SELECT from_vertex_id, to_vertex_id FROM graph_edges
    UNION
    SELECT to_vertex_id AS from_vertex_id, from_vertex_id AS to_vertex_id FROM graph_edges
),
reachable AS (
    SELECT vertex_id AS start_vertex, vertex_id AS reached_vertex FROM vertices
    UNION
    SELECT r.start_vertex, e.to_vertex_id
    FROM reachable r
    INNER JOIN undirected_edges e ON r.reached_vertex = e.from_vertex_id
),
component_membership AS (
    SELECT start_vertex AS vertex_id, MIN(reached_vertex) AS component_id
    FROM reachable GROUP BY start_vertex
),
component_edges AS (
    SELECT c.component_id, COUNT(*) AS total_directed_edges
    FROM graph_edges e
    INNER JOIN component_membership c ON e.from_vertex_id = c.vertex_id
    GROUP BY c.component_id
)

SELECT c.component_id,
    COUNT(*) AS total_vertices,
    COUNT(DISTINCT v.stop_id) AS total_directional_stops,
    COUNT(DISTINCT v.parent_station) AS total_parent_stations,
    COUNT(DISTINCT v.route_id) AS total_routes,
    STRING_AGG(DISTINCT v.route_id, ', ' ORDER BY v.route_id) AS routes,
    COALESCE(e.total_directed_edges, 0) AS total_directed_edges,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM vertices), 2) AS vertex_percentage
FROM component_membership c
INNER JOIN vertices v ON c.vertex_id = v.vertex_id
LEFT JOIN component_edges e ON c.component_id = e.component_id
GROUP BY c.component_id, e.total_directed_edges
ORDER BY total_vertices DESC, c.component_id;
