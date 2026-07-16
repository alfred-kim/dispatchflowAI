CREATE TABLE gps_locations (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    dispatch_job_id UUID,
    driver_id UUID NOT NULL,

    latitude DOUBLE PRECISION NOT NULL
        CHECK (latitude BETWEEN -90 AND 90),

    longitude DOUBLE PRECISION NOT NULL
        CHECK (longitude BETWEEN -180 AND 180),

    accuracy_meters NUMERIC(6,2),

    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_gps_locations_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id),

    CONSTRAINT fk_gps_locations_driver
        FOREIGN KEY (driver_id)
        REFERENCES drivers(id)
);

CREATE INDEX idx_gps_locations_driver_recorded_at
    ON gps_locations (driver_id, recorded_at DESC);

CREATE INDEX idx_gps_locations_dispatch_job
    ON gps_locations (dispatch_job_id);

CREATE INDEX idx_gps_locations_recorded_at
    ON gps_locations (recorded_at);
