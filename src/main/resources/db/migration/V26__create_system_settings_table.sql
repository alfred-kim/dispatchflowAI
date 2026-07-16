CREATE TABLE system_settings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID,

    key VARCHAR(100) NOT NULL,

    value JSONB NOT NULL,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_system_settings_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id)
);

CREATE UNIQUE INDEX idx_system_settings_organization_key
    ON system_settings (organization_id, key);
