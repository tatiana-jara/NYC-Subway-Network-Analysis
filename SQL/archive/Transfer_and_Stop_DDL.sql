-- Development history only. The schema dump already includes these definitions.
ALTER TABLE static_stop_times
ADD CONSTRAINT fk_static_stop_times_trip
    FOREIGN KEY (trip_id) REFERENCES static_trips(trip_id),
ADD CONSTRAINT fk_static_stop_times_stop
    FOREIGN KEY (stop_id) REFERENCES static_stops(stop_id);

CREATE TABLE static_transfers (
    from_stop_id TEXT NOT NULL,
    to_stop_id TEXT NOT NULL,
    transfer_type INTEGER NOT NULL,
    min_transfer_time INTEGER,
    PRIMARY KEY (from_stop_id, to_stop_id)
);

ALTER TABLE static_transfers
ADD CONSTRAINT fk_static_transfers_origin
    FOREIGN KEY (from_stop_id) REFERENCES static_stops(stop_id),
ADD CONSTRAINT fk_static_transfers_destination
    FOREIGN KEY (to_stop_id) REFERENCES static_stops(stop_id);
