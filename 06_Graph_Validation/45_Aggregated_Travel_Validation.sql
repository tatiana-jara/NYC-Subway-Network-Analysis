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

vertices AS (
    SELECT DISTINCT CONCAT(o.stop_id, '_', o.route_id) AS vertex_id
    FROM ordered_stops o
    INNER JOIN static_stops s ON o.stop_id = s.stop_id
    INNER JOIN static_routes r ON o.route_id = r.route_id
),

travel_edges AS (
    SELECT
        trip_id,
        route_id,
        CONCAT(stop_id, '_', route_id) AS from_vertex_id,
        CONCAT(next_stop_id, '_', route_id) AS to_vertex_id,
        EXTRACT(EPOCH FROM (
            NULLIF(next_arrival_time, '')::INTERVAL - NULLIF(departure_time, '')::INTERVAL
        )) AS travel_time_seconds
    FROM ordered_stops
    WHERE next_stop_id IS NOT NULL
),

aggregated_edges AS (
    SELECT from_vertex_id, to_vertex_id, route_id,
        COUNT(*) AS total_observations,
        COUNT(DISTINCT trip_id) AS total_trips,
        COUNT(DISTINCT travel_time_seconds) AS distinct_travel_times,
        MIN(travel_time_seconds) AS minimum_travel_seconds,
        MAX(travel_time_seconds) AS maximum_travel_seconds,
        ROUND(AVG(travel_time_seconds), 2) AS weight_seconds,
        ROUND(STDDEV_SAMP(travel_time_seconds), 2) AS standard_deviation_seconds
    FROM travel_edges
    GROUP BY from_vertex_id, to_vertex_id, route_id
)

SELECT
    COUNT(*) AS total_aggregated_edges,
    COUNT(DISTINCT (e.from_vertex_id, e.to_vertex_id)) AS unique_directed_edges,
    COUNT(*) - COUNT(DISTINCT (e.from_vertex_id, e.to_vertex_id)) AS duplicate_edges,
    SUM(e.total_observations) AS total_original_observations,
    COUNT(DISTINCT e.route_id) AS total_routes,
    COUNT(*) FILTER (WHERE origin.vertex_id IS NULL) AS invalid_origin_vertices,
    COUNT(*) FILTER (WHERE destination.vertex_id IS NULL) AS invalid_destination_vertices,
    COUNT(*) FILTER (WHERE e.from_vertex_id = e.to_vertex_id) AS self_loops,
    COUNT(*) FILTER (WHERE e.weight_seconds IS NULL) AS missing_weights,
    COUNT(*) FILTER (WHERE e.weight_seconds <= 0) AS nonpositive_weights,
    COUNT(*) FILTER (WHERE e.weight_seconds NOT BETWEEN e.minimum_travel_seconds
        AND e.maximum_travel_seconds) AS inconsistent_weights,
    COUNT(*) FILTER (WHERE e.distinct_travel_times > 1) AS variable_travel_time_edges,
    COUNT(*) FILTER (WHERE e.distinct_travel_times = 1) AS constant_travel_time_edges,
    COUNT(*) FILTER (WHERE e.total_observations = 1) AS single_observation_edges,
    COUNT(*) FILTER (WHERE e.standard_deviation_seconds IS NULL) AS missing_standard_deviations,
    COUNT(*) FILTER (WHERE
        (e.total_observations = 1 AND e.standard_deviation_seconds IS NOT NULL)
        OR (e.total_observations > 1 AND e.standard_deviation_seconds IS NULL)
    ) AS inconsistent_standard_deviations,
    COUNT(*) FILTER (WHERE e.total_trips > e.total_observations) AS inconsistent_trip_counts,
    ROUND((1 - COUNT(*)::NUMERIC / NULLIF(SUM(e.total_observations), 0)) * 100, 2) AS reduction_percentage
FROM aggregated_edges e
LEFT JOIN vertices origin ON e.from_vertex_id = origin.vertex_id
LEFT JOIN vertices destination ON e.to_vertex_id = destination.vertex_id;
