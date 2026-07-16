CREATE TABLE job_assignments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    dispatch_job_id UUID NOT NULL,
    user_id UUID NOT NULL,

    role_in_job VARCHAR(30) NOT NULL DEFAULT 'PRIMARY',

    status VARCHAR(20) NOT NULL DEFAULT 'OFFERED',

    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_job_assignments_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id),

    CONSTRAINT fk_job_assignments_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

CREATE INDEX idx_job_assignments_dispatch_job
    ON job_assignments (dispatch_job_id);

CREATE INDEX idx_job_assignments_user
    ON job_assignments (user_id);
