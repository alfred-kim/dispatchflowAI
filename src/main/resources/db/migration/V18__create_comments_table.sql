CREATE TABLE comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    dispatch_job_id UUID NOT NULL,
    user_id UUID NOT NULL,

    body TEXT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_comments_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id),

    CONSTRAINT fk_comments_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

CREATE INDEX idx_comments_dispatch_job_created_at
    ON comments (dispatch_job_id, created_at);
