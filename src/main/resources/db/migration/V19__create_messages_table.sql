CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    sender_id UUID NOT NULL,
    recipient_id UUID NOT NULL,
    dispatch_job_id UUID,

    body TEXT NOT NULL,

    sent_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    read_at TIMESTAMPTZ,

    CONSTRAINT fk_messages_sender
        FOREIGN KEY (sender_id)
        REFERENCES users(id),

    CONSTRAINT fk_messages_recipient
        FOREIGN KEY (recipient_id)
        REFERENCES users(id),

    CONSTRAINT fk_messages_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id)
);

CREATE INDEX idx_messages_recipient_sent_at
    ON messages (recipient_id, sent_at DESC);

CREATE INDEX idx_messages_dispatch_job
    ON messages (dispatch_job_id);
