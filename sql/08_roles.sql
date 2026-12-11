REVOKE ALL ON DATABASE service_center FROM PUBLIC; 
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'observer') THEN
        CREATE ROLE observer WITH LOGIN PASSWORD 'pass_observer' NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'operator') THEN
        CREATE ROLE operator WITH LOGIN PASSWORD 'pass_operator' NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
END
$$;

GRANT CONNECT ON DATABASE service_center_db TO observer, operator;
GRANT USAGE ON SCHEMA public TO observer, operator;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO observer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO observer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO operator;

GRANT INSERT, UPDATE ON Customer, Devices, Orders, Order_services TO operator;

GRANT USAGE, SELECT ON SEQUENCE 
    customer_id_seq, 
    devices_id_seq, 
    orders_id_seq, 
    order_services_id_seq 
TO operator;
