SELECT pg_terminate_backend(pg_stat_activity.pid)
FROM pg_stat_activity
WHERE pg_stat_activity.datname = 'service_center'
  AND pid <> pg_backend_pid();

DROP DATABASE IF EXISTS service_center;

CREATE DATABASE service_center
    WITH OWNER = postgres
    ENCODING = 'UTF8'
    CONNECTION LIMIT = -1;
