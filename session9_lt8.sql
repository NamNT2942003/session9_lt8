DROP SCHEMA IF EXISTS lt8 CASCADE;
CREATE SCHEMA lt8;
SET search_path TO lt8;

CREATE TABLE Customers(
  customer_id SERIAL PRIMARY KEY,
  name        VARCHAR(150),
  total       DECIMAL(10,2)
);


CREATE TABLE Orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(10,2)
);
INSERT INTO Customers (name, total) VALUES
                                        ('Nguyễn Văn An', 225.50),
                                        ('Trần Thị Bích', 500.00),
                                        ('Lê Minh Cường', 0.00);
INSERT INTO Orders (customer_id, total_amount) VALUES
                                                   (1, 150.00),
                                                   (1, 75.50),
                                                   (2, 500.00);

CREATE PROCEDURE add_order_and_update_customer(
    p_customer_id INT, p_amount NUMERIC)
LANGUAGE plpgsql
AS $$
    begin
        SELECT c.customer_id into p_customer_id FROM Customers c
        WHERE c.customer_id =p_customer_id;
        IF NOT FOUND then RAISE notice 'user not found';
        END IF;
        INSERT INTO Orders(customer_id, total_amount) VALUES
        (p_customer_id,p_amount);
        UPDATE Customers
        SET total = total + p_amount
        WHERE customer_id = p_customer_id;

        EXCEPTION
        WHEN others then
        RAISE NOTICE 'Error: %',SQLERRM;
    end
    $$;
DO $$
    begin
        call add_order_and_update_customer(1,100);
    end;

    $$;
SELECT * FROM Customers c
