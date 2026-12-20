CREATE TABLE trips (
    trip_uid TEXT PRIMARY KEY,
    trip_id TEXT,
    route_id TEXT,
    direction_id INTEGER,
    start_time BIGINT,
    vehicle_id TEXT,
    last_observed BIGINT,
    marked_past BIGINT,
    num_updates INTEGER,
    num_schedule_changes INTEGER,
    num_schedule_rewrites INTEGER
);