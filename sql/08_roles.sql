REVOKE ALL ON DATABASE service_center FROM PUBLIC; 
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'sc_observer') THEN
        CREATE ROLE sc_observer WITH LOGIN PASSWORD 'pass_observer' NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'sc_operator') THEN
        CREATE ROLE sc_operator WITH LOGIN PASSWORD 'pass_operator' NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
END
$$;

GRANT CONNECT ON DATABASE service_center TO sc_observer, sc_operator;
GRANT USAGE ON SCHEMA public TO sc_observer, sc_operator;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO sc_observer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO sc_observer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO sc_operator;

GRANT INSERT, UPDATE ON Customer, Devices, Orders, Order_services TO sc_operator;

GRANT USAGE, SELECT ON SEQUENCE 
    customer_id_seq, 
    devices_id_seq, 
    orders_id_seq, 
    order_services_id_seq 
TO sc_operator;
