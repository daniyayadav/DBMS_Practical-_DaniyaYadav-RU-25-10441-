
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 5
-- Question: 5.2
-- Practical: Automated Audit Trail

CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Stock INT,
    Price NUMERIC(10,2)
);

CREATE TABLE Product_Audit (
    Audit_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Product_ID INT,
    Old_Stock INT,
    New_Stock INT,
    Old_Price NUMERIC(10,2),
    New_Price NUMERIC(10,2),
    Operation_Type VARCHAR(20),
    Changed_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Changed_By VARCHAR(100)
);

INSERT INTO Product VALUES
(1, 'Laptop', 20, 50000),
(2, 'Mouse', 100, 500),
(3, 'Keyboard', 50, 1500);

-- Trigger function

CREATE OR REPLACE FUNCTION audit_product()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN

        INSERT INTO Product_Audit(
            Product_ID,
            Old_Stock,
            New_Stock,
            Old_Price,
            New_Price,
            Operation_Type,
            Changed_By
        )
        VALUES (
            OLD.Product_ID,
            OLD.Stock,
            NEW.Stock,
            OLD.Price,
            NEW.Price,
            'UPDATE',
            CURRENT_USER
        );

        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN

        INSERT INTO Product_Audit(
            Product_ID,
            Old_Stock,
            Old_Price,
            Operation_Type,
            Changed_By
        )
        VALUES (
            OLD.Product_ID,
            OLD.Stock,
            OLD.Price,
            'DELETE',
            CURRENT_USER
        );

        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Create trigger

CREATE TRIGGER product_audit_trigger
AFTER UPDATE OR DELETE
ON Product
FOR EACH ROW
EXECUTE FUNCTION audit_product();

-- Update product

UPDATE Product
SET Stock = 30,
    Price = 52000
WHERE Product_ID = 1;

-- Delete product

DELETE FROM Product
WHERE Product_ID = 2;

-- View audit records

SELECT * FROM Product_Audit;

-- View remaining products

SELECT * FROM Product;

-- ==========================================
-- DATABASE ROLES AND ACCESS CONTROL
-- ==========================================

-- Create roles

CREATE ROLE administrator;
CREATE ROLE inventory_manager;
CREATE ROLE read_only_auditor;

-- Administrator permissions

GRANT ALL PRIVILEGES ON Product, Product_Audit
TO administrator;

-- Inventory manager permissions

GRANT SELECT, INSERT, UPDATE, DELETE
ON Product TO inventory_manager;

-- Read-only auditor permissions

GRANT SELECT
ON Product, Product_Audit
TO read_only_auditor;

-- Sequence permissions

GRANT USAGE, SELECT
ON SEQUENCE product_audit_audit_id_seq
TO administrator;
