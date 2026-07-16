CREATE TABLE attachments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    dispatch_job_id UUID NOT NULL,
    uploaded_by UUID NOT NULL,

    file_name VARCHAR(255) NOT NULL,
    storage_url TEXT NOT NULL,

    file_size BIGINT NOT NULL,
    mime_type VARCHAR(100) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_attachments_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id),

    CONSTRAINT fk_attachments_uploaded_by
        FOREIGN KEY (uploaded_by)
        REFERENCES users(id),

    CONSTRAINT chk_attachments_file_size
        CHECK (file_size > 0)
);

CREATE INDEX idx_attachments_dispatch_job
    ON attachments(dispatch_job_id);

CREATE INDEX idx_attachments_uploaded_by
    ON attachments(uploaded_by);
