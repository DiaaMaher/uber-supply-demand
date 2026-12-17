DROP TABLE IF EXISTS stg_ride_requests;

CREATE TABLE stg_ride_requests (
    request_id    TEXT,
    pickup_point  TEXT,
    driver_id     TEXT,
    status        TEXT,
    request_ts    TEXT,
    drop_ts       TEXT
);