REVOKE ALL ON DATABASE service_center FROM PUBLIC; 
REVOKE ALL ON SCHEMA service_center FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA service_center FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA service_center FROM PUBLIC;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'sc_owner') THEN
        CREATE ROLE sc_owner WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'sc_observer') THEN
        CREATE ROLE sc_observer WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'sc_operator') THEN
        CREATE ROLE sc_operator WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
    END IF;
END
$$;

GRANT ALL PRIVILEGES ON DATABASE service_center TO sc_owner WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON SCHEMA service_center TO sc_owner WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA service_center TO sc_owner WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA service_center TO sc_owner WITH GRANT OPTION;

ALTER DEFAULT PRIVILEGES IN SCHEMA service_center 
    GRANT ALL PRIVILEGES ON TABLES TO sc_owner WITH GRANT OPTION;
ALTER DEFAULT PRIVILEGES IN SCHEMA service_center 
    GRANT ALL PRIVILEGES ON SEQUENCES TO sc_owner WITH GRANT OPTION;

GRANT CONNECT ON DATABASE service_center TO sc_observer;
GRANT USAGE ON SCHEMA service_center TO sc_observer;
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO sc_observer;
ALTER DEFAULT PRIVILEGES IN SCHEMA service_center GRANT SELECT ON TABLES TO sc_observer;


GRANT CONNECT ON DATABASE service_center TO sc_operator;
GRANT USAGE ON SCHEMA service_center TO sc_operator;
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO sc_operator;

GRANT INSERT ON service_center.Customer, service_center.Devices TO sc_operator;
GRANT INSERT, UPDATE ON service_center.Orders, service_center.Order_services TO sc_operator;

GRANT USAGE, SELECT ON SEQUENCE 
    service_center.customer_id_seq, 
    service_center.devices_id_seq, 
    service_center.orders_id_seq, 
    service_center.order_services_id_seq 
TO sc_operator;
