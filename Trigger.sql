
-- ==========================================================
--                        TRIGGERS
-- ==========================================================

-- 1. Booking Validation
CREATE OR REPLACE TRIGGER trg_booking_validate
BEFORE INSERT ON booking_master
FOR EACH ROW
DECLARE v_status CHAR(15);
BEGIN
  SELECT status INTO v_status FROM property_master WHERE property_id=:NEW.property_id;
  IF v_status IN ('BOOKED','SOLD') THEN
    RAISE_APPLICATION_ERROR(-20001,'Property already booked or sold!');
  END IF;
END;
/

-- 2. Payment Validation
CREATE OR REPLACE TRIGGER trg_payment_validate
BEFORE INSERT ON payment_master
FOR EACH ROW
DECLARE
  v_paid   NUMBER;
  v_amount NUMBER;
BEGIN
  SELECT NVL(SUM(payment_amount),0)
  INTO v_paid
  FROM payment_master
  WHERE booking_id = :NEW.booking_id;

  SELECT booking_amount
  INTO v_amount
  FROM booking_master
  WHERE booking_id = :NEW.booking_id;

  IF v_paid + :NEW.payment_amount > v_amount THEN
    RAISE_APPLICATION_ERROR(-20005,'Payment exceeds booking amount!');
  END IF;
END;
/


-- 3. Property Price History
CREATE OR REPLACE TRIGGER trg_property_price_history
AFTER INSERT ON ownership_master
FOR EACH ROW
DECLARE
    v_history_id NUMBER;
BEGIN
    SELECT NVL(MAX(history_id),0) + 1
    INTO v_history_id
    FROM property_price_history;

    INSERT INTO property_price_history
    VALUES (
        v_history_id,
        :NEW.property_id,
        SYSDATE
    );
END;
/


-- 4. Customer Contact Duplicate
CREATE OR REPLACE TRIGGER trg_customer_contact_duplicate
BEFORE INSERT ON customer_master
FOR EACH ROW
DECLARE v_count NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_count FROM customer_master WHERE contact_no=:NEW.contact_no;
  IF v_count>0 THEN
    RAISE_APPLICATION_ERROR(-20002,'Duplicate contact number!');
  END IF;
END;
/

-- 5. Audit Booking
CREATE OR REPLACE TRIGGER trg_audit_booking
AFTER INSERT ON booking_master
FOR EACH ROW
DECLARE
    v_log_id NUMBER;
BEGIN
    SELECT NVL(MAX(log_id), 0) + 1
    INTO v_log_id
    FROM audit_log;

    INSERT INTO audit_log
    VALUES (
        v_log_id,
        'BOOKING_MASTER',
        'INSERT',
        'Booking inserted. ID=' || :NEW.booking_id,
        SYSDATE
    );
END;
/


-- 6. Audit Payment
CREATE OR REPLACE TRIGGER trg_audit_payment
AFTER INSERT ON payment_master
FOR EACH ROW
DECLARE
    v_log_id NUMBER;
BEGIN
    SELECT NVL(MAX(log_id), 0) + 1
    INTO v_log_id
    FROM audit_log;

    INSERT INTO audit_log
    VALUES (
        v_log_id,
        'PAYMENT_MASTER',
        'INSERT',
        'Payment recorded. ID=' || :NEW.payment_id,
        SYSDATE
    );
END;
/


-- 7. Maintenance Auto Date
CREATE OR REPLACE TRIGGER trg_maintenance_auto_date
BEFORE UPDATE ON maintenance_master
FOR EACH ROW
BEGIN
  :NEW.updated_on := SYSDATE;
END;
/

-- 8. Block Update After Sold
CREATE OR REPLACE TRIGGER trg_block_update_after_sold
BEFORE UPDATE ON property_master
FOR EACH ROW
BEGIN
  IF :OLD.status='SOLD' THEN
    RAISE_APPLICATION_ERROR(-20003,'Cannot update SOLD property!');
  END IF;
END;
/



-- 9. Property Status Control (auto mark SOLD after ownership)
CREATE OR REPLACE TRIGGER trg_property_status_control
AFTER INSERT ON ownership_master
FOR EACH ROW
BEGIN
    UPDATE property_master
    SET status = 'SOLD'
    WHERE property_id = :NEW.property_id;
END;
/