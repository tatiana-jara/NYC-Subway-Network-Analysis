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
)

SELECT DISTINCT
    origin.vertex_id AS from_vertex_id,
    destination.vertex_id AS to_vertex_id,
    origin.stop_id AS from_stop_id,
    destination.stop_id AS to_stop_id,
    origin.stop_name AS from_station_name,
    destination.stop_name AS to_station_name,
    origin.parent_station AS from_parent_station,
    destination.parent_station AS to_parent_station,
    origin.route_id AS from_route_id,
    destination.route_id AS to_route_id,
    tr.transfer_type,
    tr.min_transfer_time AS weight_seconds,
    CASE WHEN origin.parent_station = destination.parent_station
        THEN 'Same Station' ELSE 'Different Station'
    END AS transfer_category,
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
ORDER BY from_vertex_id, to_vertex_id, weight_seconds;
