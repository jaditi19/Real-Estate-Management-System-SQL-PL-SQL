
-- ==========================================================
--                       TABLES
-- ==========================================================

CREATE TABLE property_master (
  property_id NUMBER PRIMARY KEY,
  property_name CHAR(40),
  type CHAR(15),
  location CHAR(30),
  price NUMBER(12,2),
  status CHAR(15)
);

CREATE TABLE customer_master (
  customer_id NUMBER PRIMARY KEY,
  customer_name CHAR(40),
  contact_no CHAR(15),
  email CHAR(40),
  address CHAR(50)
);

CREATE TABLE agent_master (
  agent_id NUMBER PRIMARY KEY,
  agent_name CHAR(40),
  phone CHAR(15),
  commission_percent NUMBER(5,2)
);

CREATE TABLE booking_master (
  booking_id NUMBER PRIMARY KEY,
  property_id NUMBER REFERENCES property_master(property_id),
  customer_id NUMBER REFERENCES customer_master(customer_id),
  agent_id NUMBER REFERENCES agent_master(agent_id),
  booking_date DATE,
  booking_amount NUMBER(12,2),
  status CHAR(15)
);

CREATE TABLE payment_master (
  payment_id NUMBER PRIMARY KEY,
  booking_id NUMBER REFERENCES booking_master(booking_id),
  payment_date DATE,
  payment_amount NUMBER(12,2),
  mode1 CHAR(10)
);

CREATE TABLE maintenance_master (
  maintenance_id NUMBER PRIMARY KEY,
  property_id NUMBER REFERENCES property_master(property_id),
  issue_description CHAR(100),
  status CHAR(10),
  updated_on DATE
);

CREATE TABLE ownership_master (
  owner_id NUMBER PRIMARY KEY,
  property_id NUMBER REFERENCES property_master(property_id),
  customer_id NUMBER REFERENCES customer_master(customer_id),
  ownership_date DATE
);

CREATE TABLE audit_log (
  log_id NUMBER PRIMARY KEY,
  table_name CHAR(30),
  operation_type CHAR(10),
  description CHAR(100),
  log_date DATE
);


CREATE TABLE property_price_history (
    HISTORY_ID   NUMBER PRIMARY KEY,
    PROPERTY_ID  NUMBER,
    CHANGE_DATE  DATE
);

-- ==========================================================
--                        SAMPLE DATA 
-- ==========================================================
-- PROPERTY
INSERT INTO property_master VALUES(1,'Green Heights','Flat','Pune',4500000,'AVAILABLE');
INSERT INTO property_master VALUES(2,'Blue Villa','Villa','Nashik',8500000,'AVAILABLE');
INSERT INTO property_master VALUES(3,'Sunset Plot','Plot','Mumbai',1200000,'AVAILABLE');
INSERT INTO property_master VALUES(4,'Lakeview Flat','Flat','Pune',5500000,'AVAILABLE');
INSERT INTO property_master VALUES(5,'Mountain Villa','Villa','Lonavala',9500000,'AVAILABLE');

-- CUSTOMER
INSERT INTO customer_master VALUES(1,'Aditi Jadhav','9999000001','aditi@gmail.com','Pune');
INSERT INTO customer_master VALUES(2,'Rohit Sharma','9999000002','rohit@gmail.com','Mumbai');
INSERT INTO customer_master VALUES(3,'Neha Patil','9999000003','neha@gmail.com','Nashik');
INSERT INTO customer_master VALUES(4,'Vikram Singh','9999000004','vikram@gmail.com','Pune');
INSERT INTO customer_master VALUES(5,'Priya Deshmukh','9999000005','priya@gmail.com','Lonavala');

-- AGENT
INSERT INTO agent_master VALUES(1,'Rajesh Agent','8888000001',2);
INSERT INTO agent_master VALUES(2,'Sneha Agent','8888000002',3);
INSERT INTO agent_master VALUES(3,'Kiran Agent','8888000003',2.5);
INSERT INTO agent_master VALUES(4,'Ramesh Agent','8888000004',3);
INSERT INTO agent_master VALUES(5,'Anita Agent','8888000005',2);

-- BOOKING
INSERT INTO booking_master VALUES(1,1,1,1,SYSDATE,4500000,'BOOKED');
INSERT INTO booking_master VALUES(2,2,2,2,SYSDATE,8500000,'BOOKED');
INSERT INTO booking_master VALUES(3,3,3,3,SYSDATE,1200000,'BOOKED');
INSERT INTO booking_master VALUES(4,4,4,4,SYSDATE,5500000,'BOOKED');
INSERT INTO booking_master VALUES(5,5,5,5,SYSDATE,9500000,'BOOKED');

-- PAYMENT
INSERT INTO payment_master VALUES(1,1,SYSDATE,4500000,'UPI');
INSERT INTO payment_master VALUES(2,2,SYSDATE,8500000,'CARD');
INSERT INTO payment_master VALUES(3,3,SYSDATE,1200000,'CASH');
INSERT INTO payment_master VALUES(4,4,SYSDATE,5500000,'UPI');
INSERT INTO payment_master VALUES(5,5,SYSDATE,9500000,'CARD');

-- MAINTENANCE
INSERT INTO maintenance_master VALUES(1,1,'Leaking tap','OPEN',SYSDATE);
INSERT INTO maintenance_master VALUES(2,2,'AC not working','OPEN',SYSDATE);
INSERT INTO maintenance_master VALUES(3,3,'Gate broken','OPEN',SYSDATE);
INSERT INTO maintenance_master VALUES(4,4,'Wall crack','OPEN',SYSDATE);
INSERT INTO maintenance_master VALUES(5,5,'Painting required','OPEN',SYSDATE);

-- OWNERSHIP
INSERT INTO ownership_master VALUES(1,1,1,SYSDATE);
INSERT INTO ownership_master VALUES(2,2,2,SYSDATE);
INSERT INTO ownership_master VALUES(3,3,3,SYSDATE);
INSERT INTO ownership_master VALUES(4,4,4,SYSDATE);
INSERT INTO ownership_master VALUES(5,5,5,SYSDATE);


