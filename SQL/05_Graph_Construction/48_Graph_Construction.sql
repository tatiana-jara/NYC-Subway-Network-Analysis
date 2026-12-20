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
        s.stop_name,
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
)

SELECT
    ROW_NUMBER() OVER (ORDER BY e.from_vertex_id, e.to_vertex_id,
        e.edge_type, e.weight_seconds) AS edge_id,
    e.from_vertex_id, e.to_vertex_id,
    origin.stop_id AS from_stop_id,
    destination.stop_id AS to_stop_id,
    origin.stop_name AS from_station_name,
    destination.stop_name AS to_station_name,
    origin.parent_station AS from_parent_station,
    destination.parent_station AS to_parent_station,
    origin.route_id AS from_route_id,
    destination.route_id AS to_route_id,
    e.weight_seconds,
    ROUND(e.weight_seconds / 60.0, 4) AS weight_minutes,
    e.edge_type
FROM graph_edges e
INNER JOIN vertices origin ON e.from_vertex_id = origin.vertex_id
INNER JOIN vertices destination ON e.to_vertex_id = destination.vertex_id
ORDER BY edge_id;
