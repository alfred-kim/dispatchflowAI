CREATE TABLE audit_logs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id UUID,
    organization_id UUID NOT NULL,

    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id UUID,

    ip_address INET,
    device VARCHAR(255),

    "timestamp" TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_audit_logs_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_audit_logs_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id)
);

CREATE INDEX idx_audit_logs_organization_timestamp
    ON audit_logs (organization_id, "timestamp" DESC);

CREATE INDEX idx_audit_logs_user
    ON audit_logs (user_id);

CREATE INDEX idx_audit_logs_entity
    ON audit_logs (entity_type, entity_id);
