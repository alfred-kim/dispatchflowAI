CREATE TABLE analytics_events (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    organization_id UUID NOT NULL,
    user_id UUID,

    event_name VARCHAR(100) NOT NULL,
    event_data JSONB,

    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_analytics_events_organization
        FOREIGN KEY (organization_id)
        REFERENCES organizations(id),

    CONSTRAINT fk_analytics_events_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

CREATE INDEX idx_analytics_events_organization_occurred_at
    ON analytics_events (organization_id, occurred_at DESC);

CREATE INDEX idx_analytics_events_event_name
    ON analytics_events (event_name);
