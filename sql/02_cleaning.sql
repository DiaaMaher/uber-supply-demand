-- creating new table to put the clean data in
DROP TABLE IF EXISTS ride_requests CASCADE;

CREATE TABLE ride_requests (
    request_id    INT PRIMARY KEY,
    pickup_point  VARCHAR(20) NOT NULL,
    driver_id     INT,
    status        VARCHAR(30) NOT NULL,
    request_time  TIMESTAMP NOT NULL,
    drop_time     TIMESTAMP,
    request_hour  SMALLINT,
    time_slot     VARCHAR(20),
    day_name      VARCHAR(10)
);
-- cleaning the data from NULL & NA. 
-- changing it to the right data type. 
-- converting (request_ts & drop_ts) into a standard PostgreSQL timestamp format.
INSERT INTO ride_requests (request_id, pickup_point, driver_id, status, request_time, drop_time)
SELECT
    request_id::INT,
    TRIM(pickup_point),
    NULLIF(NULLIF(TRIM(driver_id), ''), 'NA')::INT,
    TRIM(status),
    CASE WHEN request_ts LIKE '%/%'
         THEN to_timestamp(request_ts, 'DD/MM/YYYY HH24:MI')
         ELSE to_timestamp(request_ts, 'DD-MM-YYYY HH24:MI:SS')
    END,
    CASE WHEN NULLIF(NULLIF(TRIM(drop_ts), ''), 'NA') IS NULL THEN NULL
         WHEN drop_ts LIKE '%/%'
         THEN to_timestamp(drop_ts, 'DD/MM/YYYY HH24:MI')
         ELSE to_timestamp(drop_ts, 'DD-MM-YYYY HH24:MI:SS')
    END
FROM stg_ride_requests;