CREATE TABLE drivers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL UNIQUE,
    vehicle_id UUID,

    license_number VARCHAR(50) NOT NULL,
    license_expiry DATE NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'OFFLINE',

    CONSTRAINT fk_drivers_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_drivers_vehicle
        FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(id)
);

CREATE INDEX idx_drivers_status
    ON drivers(status);

CREATE INDEX idx_drivers_vehicle_id
    ON drivers(vehicle_id);
