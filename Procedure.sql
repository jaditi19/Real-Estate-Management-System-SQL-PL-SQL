
-- ==========================================================
--                       PROCEDURES
-- ==========================================================

-- 1. Add Property
CREATE OR REPLACE PROCEDURE proc_add_property(
  p_id NUMBER, p_name CHAR, p_type CHAR, p_location CHAR, p_price NUMBER
) AS
BEGIN
  INSERT INTO property_master(property_id, property_name, type, location, price, status)
  VALUES (p_id, p_name, p_type, p_location, p_price, 'AVAILABLE');
END;
/

-- 2. Update Property Price
CREATE OR REPLACE PROCEDURE proc_update_property_price(
  p_id NUMBER, p_price NUMBER
) AS
BEGIN
  UPDATE property_master SET price=p_price WHERE property_id=p_id;
END;
/

-- 3. Register Customer
CREATE OR REPLACE PROCEDURE proc_register_customer(
  c_id NUMBER, c_name CHAR, c_contact CHAR, c_email CHAR, c_address CHAR
) AS
BEGIN
  INSERT INTO customer_master(customer_id, customer_name, contact_no, email, address)
  VALUES (c_id, c_name, c_contact, c_email, c_address);
END;
/

-- 4. Book Property
CREATE OR REPLACE PROCEDURE proc_book_property(
  b_id NUMBER, p_id NUMBER, c_id NUMBER, a_id NUMBER, b_amount NUMBER
) AS
BEGIN
  INSERT INTO booking_master(booking_id, property_id, customer_id, agent_id, booking_date, booking_amount, status)
  VALUES (b_id, p_id, c_id, a_id, SYSDATE, b_amount, 'BOOKED');
  UPDATE property_master SET status='BOOKED' WHERE property_id=p_id;
END;
/

-- 5. Cancel Booking
CREATE OR REPLACE PROCEDURE proc_cancel_booking(p_booking_id NUMBER) AS
  v_property_id NUMBER;
BEGIN
  SELECT property_id INTO v_property_id FROM booking_master WHERE booking_id=p_booking_id;
  UPDATE booking_master SET status='CANCELLED' WHERE booking_id=p_booking_id;
  UPDATE property_master SET status='AVAILABLE' WHERE property_id=v_property_id;
END;
/

-- 6. Record Payment
CREATE OR REPLACE PROCEDURE proc_record_payment(
  p_id NUMBER, b_id NUMBER, p_amount NUMBER, p_mode CHAR
) AS
BEGIN
  INSERT INTO payment_master(payment_id, booking_id, payment_date, payment_amount, mode1)
  VALUES (p_id, b_id, SYSDATE, p_amount, p_mode);
END;
/

-- 7. Add Maintenance Request
CREATE OR REPLACE PROCEDURE proc_add_maintenance(
  m_id NUMBER, p_id NUMBER, issue CHAR
) AS
BEGIN
  INSERT INTO maintenance_master(maintenance_id, property_id, issue_description, status, updated_on)
  VALUES (m_id, p_id, issue, 'OPEN', SYSDATE);
END;
/

-- 8. Close Maintenance
CREATE OR REPLACE PROCEDURE proc_close_maintenance(m_id NUMBER) AS
BEGIN
  UPDATE maintenance_master SET status='CLOSED', updated_on=SYSDATE WHERE maintenance_id=m_id;
END;
/

-- 9. Transfer Ownership
CREATE OR REPLACE PROCEDURE proc_transfer_ownership(
  o_id NUMBER, p_id NUMBER, c_id NUMBER
) AS
BEGIN
  INSERT INTO ownership_master(owner_id, property_id, customer_id, ownership_date)
  VALUES (o_id, p_id, c_id, SYSDATE);
END;
/


-- 10. Get Property Details
CREATE OR REPLACE PROCEDURE proc_get_property_details(p_id NUMBER) AS
  v_name CHAR(40); v_type CHAR(15); v_loc CHAR(30); v_price NUMBER; v_status CHAR(15);
BEGIN
  SELECT property_name,type,location,price,status INTO v_name,v_type,v_loc,v_price,v_status
  FROM property_master WHERE property_id=p_id;
  DBMS_OUTPUT.PUT_LINE('Property: '||v_name||', Type: '||v_type||', Location: '||v_loc||', Price: '||v_price||', Status: '||v_status);
END;
/
