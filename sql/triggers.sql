--ASSIGN AN EMPLOYEES RENTINGS TO A MANAGER WHEN THE EMPLOYEE IS DELETED
CREATE OR REPLACE FUNCTION hotel_management.assign_employee_renting_to_manager()
RETURNS TRIGGER AS $$
BEGIN
UPDATE hotel_management.renting r
SET employee_sin = h.manager_sin
    FROM hotel_management.hotel h
WHERE r.hotel_num = h.hotel_num
  AND r.chain_id = h.chain_id
  AND r.employee_sin = OLD.sin;

RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trigger_assign_employee_renting_to_manager
BEFORE DELETE ON hotel_management.employee
FOR EACH ROW
EXECUTE FUNCTION hotel_management.assign_employee_renting_to_manager();


--WHEN A RENTING IS DELETED DELETE IT AND THEN PUT THE RESULT IN ARCHIVE
CREATE OR REPLACE FUNCTION hotel_management.archive_renting_function()
RETURNS TRIGGER AS $$
BEGIN
INSERT INTO hotel_management.archive (
    type, start_date, end_date, customer_first_name, customer_middle_name, customer_last_name, chain_id, hotel_num, room_num
)
SELECT
    'renting',
    OLD.checkin_date,
    OLD.checkout_date,
    c.first_name,
    c.middle_name,
    c.last_name,
    OLD.chain_id,
    OLD.hotel_num,
    OLD.room_num
FROM hotel_management.customer c
WHERE c.customer_id = OLD.customer_id;

RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trigger_archive_renting_on_delete
BEFORE DELETE ON hotel_management.renting
FOR EACH ROW
EXECUTE FUNCTION hotel_management.archive_renting_function();


--WHEN A BOOKING IS DELETED
CREATE OR REPLACE FUNCTION hotel_management.archive_booking_function()
RETURNS TRIGGER AS $$
BEGIN
INSERT INTO hotel_management.archive (
    type, start_date, end_date, customer_first_name, customer_middle_name, customer_last_name, chain_id, hotel_num, room_num
)
SELECT
    'booking',
    OLD.start_date,
    OLD.end_date,
    c.first_name,
    c.middle_name,
    c.last_name,
    OLD.chain_id,
    OLD.hotel_num,
    OLD.room_num
FROM hotel_management.customer c
WHERE c.customer_id = OLD.customer_id;

RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trigger_archive_booking_on_delete
BEFORE DELETE ON hotel_management.booking
FOR EACH ROW
EXECUTE FUNCTION hotel_management.archive_booking_function();

--MANAGER TRIGGER
CREATE OR REPLACE FUNCTION hotel_management.manager_role_check()
RETURNS TRIGGER AS $$
BEGIN
    IF NOT EXISTS (
    SELECT 1 FROM hotel_management.employee_role
    WHERE sin = NEW.manager_sin AND role = 'Manager'
    ) THEN RAISE EXCEPTION 'Employee with SIN % is not a manager and cannot be assigned to a hotel.', NEW.manager_sin;
END IF;

RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_manager_role_check
BEFORE INSERT OR UPDATE ON hotel_management.hotel
FOR EACH ROW EXECUTE FUNCTION hotel_management.manager_role_check();