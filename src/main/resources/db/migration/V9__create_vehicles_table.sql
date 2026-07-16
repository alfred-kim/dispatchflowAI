CREATE TABLE vehicles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    plate_number VARCHAR(20) NOT NULL,

    make VARCHAR(60),
    model VARCHAR(60),

    year SMALLINT
        CHECK (year > 1980),

    capacity NUMERIC(10,2),

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    CONSTRAINT fk_vehicles_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id),

    CONSTRAINT uq_vehicles_organization_plate
        UNIQUE (organization_id, plate_number)
);

CREATE INDEX idx_vehicles_status
    ON vehicles (status);
