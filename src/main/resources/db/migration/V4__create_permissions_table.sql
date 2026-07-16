CREATE TABLE permissions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    permission_name VARCHAR(100) NOT NULL,
    description TEXT,

    CONSTRAINT uq_permissions_permission_name
        UNIQUE (permission_name)
);
