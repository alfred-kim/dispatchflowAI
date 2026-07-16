CREATE TABLE login_history (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id UUID NOT NULL,

    ip_address INET,
    device VARCHAR(255),

    login_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    success BOOLEAN NOT NULL,

    CONSTRAINT fk_login_history_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

CREATE INDEX idx_login_history_user_login_at
    ON login_history (user_id, login_at DESC);
