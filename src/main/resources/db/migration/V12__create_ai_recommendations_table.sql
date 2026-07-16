CREATE TABLE ai_recommendations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    dispatch_job_id UUID NOT NULL,

    recommendation TEXT NOT NULL,

    confidence_score NUMERIC(5,4) NOT NULL,

    model_version VARCHAR(50) NOT NULL,

    generated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_ai_recommendations_dispatch_job
        FOREIGN KEY (dispatch_job_id)
        REFERENCES dispatch_jobs(id),

    CONSTRAINT chk_ai_recommendations_confidence
        CHECK (
            confidence_score >= 0
            AND confidence_score <= 1
        )
);

CREATE INDEX idx_ai_recommendations_dispatch_job
    ON ai_recommendations(dispatch_job_id);

CREATE INDEX idx_ai_recommendations_generated_at
    ON ai_recommendations(generated_at);
