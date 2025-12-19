
-- ==========================================================
--                        VIEWS
-- ==========================================================

CREATE VIEW vw_available_properties AS
SELECT * FROM property_master WHERE status='AVAILABLE';

CREATE VIEW vw_booking_details AS
SELECT b.booking_id, p.property_name, c.customer_name, a.agent_name, b.booking_date, b.booking_amount, b.status
FROM booking_master b
JOIN property_master p ON b.property_id = p.property_id
JOIN customer_master c ON b.customer_id = c.customer_id
JOIN agent_master a ON b.agent_id = a.agent_id;

CREATE VIEW vw_payment_history AS
SELECT p.payment_id, b.booking_id, c.customer_name, p.payment_date, p.payment_amount, p.mode1
FROM payment_master p
JOIN booking_master b ON p.booking_id = b.booking_id
JOIN customer_master c ON b.customer_id = c.customer_id;

CREATE VIEW vw_agent_performance AS
SELECT a.agent_name, COUNT(b.booking_id) AS total_bookings, SUM(b.booking_amount) AS total_sales
FROM agent_master a
LEFT JOIN booking_master b ON a.agent_id = b.agent_id
GROUP BY a.agent_name;

CREATE VIEW vw_property_maintenance AS
SELECT m.maintenance_id, p.property_name, m.issue_description, m.status, m.updated_on
FROM maintenance_master m
JOIN property_master p ON m.property_id = p.property_id
WHERE m.status='OPEN';

CREATE VIEW vw_ownership_details AS
SELECT o.owner_id, p.property_name, c.customer_name, o.ownership_date
FROM ownership_master o
JOIN property_master p ON o.property_id = p.property_id
JOIN customer_master c ON o.customer_id = c.customer_id;

CREATE VIEW vw_customer_profile AS
SELECT c.customer_name, c.contact_no, COUNT(b.booking_id) AS total_bookings, SUM(b.booking_amount) AS total_amount
FROM customer_master c
LEFT JOIN booking_master b ON c.customer_id = b.customer_id
GROUP BY c.customer_name, c.contact_no;

CREATE VIEW vw_property_full_info AS
SELECT p.property_id, p.property_name, p.type, p.location, p.price, p.status,
       NVL(b.booking_amount,0) AS booking_amount,
       NVL(m.status,'NONE') AS maintenance_status
FROM property_master p
LEFT JOIN booking_master b ON p.property_id = b.property_id
LEFT JOIN maintenance_master m ON p.property_id = m.property_id;