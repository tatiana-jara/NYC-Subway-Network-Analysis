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
        trip_id,
        route_id,
        CONCAT(stop_id, '_', route_id) AS from_vertex_id,
        CONCAT(next_stop_id, '_', route_id) AS to_vertex_id,
        stop_id AS from_stop_id,
        next_stop_id AS to_stop_id,
        EXTRACT(EPOCH FROM (
            NULLIF(next_arrival_time, '')::INTERVAL - NULLIF(departure_time, '')::INTERVAL
        )) AS travel_time_seconds
    FROM ordered_stops
    WHERE next_stop_id IS NOT NULL
)

SELECT
    e.from_vertex_id, e.to_vertex_id, e.from_stop_id, e.to_stop_id,
    origin.stop_name AS from_station_name,
    destination.stop_name AS to_station_name,
    e.route_id,
    COUNT(*) AS total_observations,
    COUNT(DISTINCT e.trip_id) AS total_trips,
    COUNT(DISTINCT e.travel_time_seconds) AS distinct_travel_times,
    MIN(e.travel_time_seconds) AS minimum_travel_seconds,
    MAX(e.travel_time_seconds) AS maximum_travel_seconds,
    ROUND(AVG(e.travel_time_seconds), 2) AS average_travel_seconds,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY e.travel_time_seconds)::NUMERIC, 2) AS median_travel_seconds,
    ROUND(STDDEV_SAMP(e.travel_time_seconds), 2) AS standard_deviation_seconds,
    ROUND(AVG(e.travel_time_seconds), 2) AS weight_seconds,
    'Travel' AS edge_type
FROM travel_edges e
INNER JOIN static_stops origin ON e.from_stop_id = origin.stop_id
INNER JOIN static_stops destination ON e.to_stop_id = destination.stop_id
GROUP BY e.from_vertex_id, e.to_vertex_id, e.from_stop_id, e.to_stop_id,
    origin.stop_name, destination.stop_name, e.route_id
ORDER BY e.route_id, e.from_vertex_id, e.to_vertex_id;
