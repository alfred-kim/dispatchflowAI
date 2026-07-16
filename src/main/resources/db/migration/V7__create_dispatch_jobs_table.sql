CREATE TABLE dispatch_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    title VARCHAR(200) NOT NULL,
    description TEXT,

    priority VARCHAR(20) NOT NULL DEFAULT 'NORMAL',
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',

    dispatcher_id UUID NOT NULL,
    assigned_user_id UUID,

    scheduled_time TIMESTAMPTZ,
    completion_time TIMESTAMPTZ,

    estimated_duration_minutes INTEGER
        CHECK (estimated_duration_minutes > 0),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_dispatch_jobs_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id),

    CONSTRAINT fk_dispatch_jobs_dispatcher
        FOREIGN KEY (dispatcher_id)
        REFERENCES users(id),

    CONSTRAINT fk_dispatch_jobs_assigned_user
        FOREIGN KEY (assigned_user_id)
        REFERENCES users(id)
);

CREATE INDEX idx_dispatch_jobs_org_status
    ON dispatch_jobs (organization_id, status);

CREATE INDEX idx_dispatch_jobs_assigned_user
    ON dispatch_jobs (assigned_user_id);

CREATE INDEX idx_dispatch_jobs_priority
    ON dispatch_jobs (priority);

CREATE INDEX idx_dispatch_jobs_scheduled_time
    ON dispatch_jobs (scheduled_time);
