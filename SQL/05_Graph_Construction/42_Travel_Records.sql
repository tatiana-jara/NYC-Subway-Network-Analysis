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

        LEAD(st.stop_sequence) OVER (
            PARTITION BY t.trip_id
            ORDER BY st.stop_sequence
        ) AS next_stop_sequence,

        LEAD(st.arrival_time) OVER (
            PARTITION BY t.trip_id
            ORDER BY st.stop_sequence
        ) AS next_arrival_time

    FROM static_stop_times st

    INNER JOIN static_trips t
        ON st.trip_id = t.trip_id

    INNER JOIN active_services a
        ON t.service_id = a.service_id
)

SELECT
    trip_id,
    route_id,
    CONCAT(stop_id, '_', route_id) AS from_vertex_id,
    CONCAT(next_stop_id, '_', route_id) AS to_vertex_id,
    stop_id AS from_stop_id,
    next_stop_id AS to_stop_id,
    stop_sequence AS from_stop_sequence,
    next_stop_sequence AS to_stop_sequence,
    departure_time,
    next_arrival_time AS arrival_time,
    EXTRACT(EPOCH FROM (
        NULLIF(next_arrival_time, '')::INTERVAL - NULLIF(departure_time, '')::INTERVAL
    )) AS travel_time_seconds,
    'Travel' AS edge_type
FROM ordered_stops
WHERE next_stop_id IS NOT NULL
ORDER BY route_id, trip_id, stop_sequence;
