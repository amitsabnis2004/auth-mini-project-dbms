-- Initialize the database with some default data
-- This file will be executed when the PostgreSQL container starts

-- Create roles enum type (will be created by SQLAlchemy, but just in case)
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'user_roles') THEN
        CREATE TYPE user_roles AS ENUM ('admin', 'student', 'guest');
    END IF;
END $$;

-- Insert default admin user (will be handled by the application)
-- This is just a placeholder file to ensure the init directory exists
