CREATE TABLE reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,
    generated_by UUID NOT NULL,

    report_type VARCHAR(50) NOT NULL,
    parameters JSONB,

    file_url TEXT,

    generated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_reports_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id),

    CONSTRAINT fk_reports_generated_by
        FOREIGN KEY (generated_by)
        REFERENCES users(id)
);

CREATE INDEX idx_reports_organization_generated_at
    ON reports (organization_id, generated_at DESC);
