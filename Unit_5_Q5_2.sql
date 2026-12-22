-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers

-- Run as a superuser (e.g. postgres)
DROP SCHEMA IF EXISTS q52 CASCADE;
CREATE SCHEMA q52;
SET search_path TO q52;

CREATE TABLE product (product_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL,
  stock INT CHECK (stock>=0), price NUMERIC(10,2) CHECK (price>0));
CREATE TABLE product_audit (audit_id SERIAL PRIMARY KEY, product_id INT, operation VARCHAR(10),
  old_stock INT, new_stock INT, old_price NUMERIC(10,2), new_price NUMERIC(10,2),
  changed_at TIMESTAMPTZ DEFAULT now(), changed_by TEXT);

-- SECURITY DEFINER lets the trigger write the audit even if the user cannot.
-- changed_by records the active role, or the login user if no role is set.
CREATE FUNCTION audit_product() RETURNS trigger LANGUAGE plpgsql
SECURITY DEFINER SET search_path = q52, pg_temp AS $$
BEGIN
  IF TG_OP='DELETE' THEN
    INSERT INTO product_audit(product_id,operation,old_stock,old_price,changed_by)
    VALUES (OLD.product_id,TG_OP,OLD.stock,OLD.price,COALESCE(NULLIF(current_setting('role'),'none'), session_user));
    RETURN OLD;
  END IF;
  IF OLD.stock IS DISTINCT FROM NEW.stock OR OLD.price IS DISTINCT FROM NEW.price THEN
    INSERT INTO product_audit(product_id,operation,old_stock,new_stock,old_price,new_price,changed_by)
    VALUES (OLD.product_id,TG_OP,OLD.stock,NEW.stock,OLD.price,NEW.price,COALESCE(NULLIF(current_setting('role'),'none'), session_user));
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER trg_product_audit AFTER UPDATE OR DELETE ON product
FOR EACH ROW EXECUTE FUNCTION audit_product();

DO $$
DECLARE r TEXT;
BEGIN
  FOREACH r IN ARRAY ARRAY['shop_admin','inventory_manager','readonly_auditor'] LOOP
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname=r) THEN EXECUTE format('CREATE ROLE %I', r); END IF;
  END LOOP;
END $$;
GRANT USAGE ON SCHEMA q52 TO shop_admin, inventory_manager, readonly_auditor;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO shop_admin;
GRANT USAGE ON SEQUENCE product_audit_audit_id_seq TO shop_admin;
GRANT SELECT ON product_audit TO shop_admin, readonly_auditor;
GRANT SELECT, UPDATE (stock, price) ON product TO inventory_manager;
GRANT SELECT ON product TO readonly_auditor;

INSERT INTO product VALUES (1,'Keyboard',20,900),(2,'Monitor',10,8000);

SET ROLE inventory_manager;
UPDATE product SET stock=18 WHERE product_id=1;       -- allowed
DELETE FROM product WHERE product_id=2;               -- SUPPOSED to fail
RESET ROLE;

SET ROLE readonly_auditor;
SELECT * FROM product ORDER BY 1;                     -- allowed
UPDATE product SET price=1 WHERE product_id=1;        -- SUPPOSED to fail
RESET ROLE;

SET ROLE shop_admin;
UPDATE product SET price=950 WHERE product_id=1;      -- allowed
DELETE FROM product WHERE product_id=2;               -- allowed
RESET ROLE;

SELECT * FROM product_audit ORDER BY audit_id;
