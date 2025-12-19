-- ==========================================================
--                        INDEXES
-- ==========================================================

CREATE INDEX idx_property_location ON property_master(location);
CREATE INDEX idx_property_status   ON property_master(status);
CREATE INDEX idx_customer_contact  ON customer_master(contact_no);
CREATE INDEX idx_booking_pid       ON booking_master(property_id);
CREATE INDEX idx_payment_bid       ON payment_master(booking_id);
CREATE INDEX idx_maintenance_pid   ON maintenance_master(property_id);
CREATE INDEX idx_ownership_pid     ON ownership_master(property_id);
CREATE INDEX idx_agent_phone       ON agent_master(phone);