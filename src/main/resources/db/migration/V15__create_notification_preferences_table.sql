CREATE TABLE notification_preferences (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    channel VARCHAR(20) NOT NULL,
    event_type VARCHAR(50) NOT NULL,

    enabled BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT fk_notification_preferences_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT uq_notification_preferences
        UNIQUE (user_id, channel, event_type)
);

CREATE INDEX idx_notification_preferences_user_channel_event
    ON notification_preferences(user_id, channel, event_type);
