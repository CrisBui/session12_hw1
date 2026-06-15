--1
CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);
--2
CREATE TABLE customer_log(
    log_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    action_time TIMESTAMP
);
-- 3
CREATE OR REPLACE FUNCTION trigger_after_insert_customer()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO customer_log(customer_name, action_time) VALUES
    (NEW.name, now());
    RETURN NEW;
end;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER after_insert_customer AFTER INSERT ON customers FOR EACH ROW
    EXECUTE FUNCTION trigger_after_insert_customer();

-- 4
INSERT INTO customers(name, email) VALUES ('Bui Son', 'bui04@gmail.com'),
                                          ('Van An', 'vanan123@gmail.com');
SELECT * FROM customer_log;

