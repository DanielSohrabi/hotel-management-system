DROP SCHEMA IF EXISTS hotel_management CASCADE;
CREATE SCHEMA hotel_management;

CREATE TABLE hotel_management.hotel_chain (
    chain_id SERIAL NOT NULL,
    office_street_number varchar(10) NOT NULL,
    office_street_name varchar(100) NOT NULL,
    office_street_apt_number varchar(10),
    office_city varchar(50) NOT NULL,
    office_province varchar(50) NOT NULL,
    office_postal_code char(6) NOT NULL,
    name varchar(100) NOT NULL,
    CONSTRAINT hotel_chain_pkey PRIMARY KEY (chain_id),
    CONSTRAINT chk_hotel_chain_office_postal_code CHECK (office_postal_code ~ '^[A-Za-z][0-9][A-Za-z][0-9][A-Za-z][0-9]$')
);

INSERT INTO hotel_management.hotel_chain VALUES (1, '100', 'Wellington Street', NULL, 'Ottawa', 'Ontario', 'K1A0A4',  'Sheraton');
INSERT INTO hotel_management.hotel_chain VALUES (2, '200', 'Albert Street', NULL, 'Ottawa', 'Ontario', 'K1P5E2',  'Marriott');
INSERT INTO hotel_management.hotel_chain VALUES (3, '300', 'Laurier Avenue', NULL, 'Ottawa', 'Ontario', 'K1N6N5',  'Holiday Inn');
INSERT INTO hotel_management.hotel_chain VALUES (4, '525', 'Legget Drive', NULL, 'Kanata', 'Ontario', 'K2K2W2',  'Brookstreet');
INSERT INTO hotel_management.hotel_chain VALUES (5, '1', 'Rideau Street', NULL, 'Ottawa', 'Ontario', 'K1N8S7',  'Fairmont');


CREATE TABLE hotel_management.hotel (
    hotel_num SERIAL NOT NULL,
    chain_id integer NOT NULL,
    rating integer,
    address_street_number varchar(10) NOT NULL,
    address_street_name varchar(100) NOT NULL,
    address_street_apt_number varchar(10),
    address_city varchar(50) NOT NULL,
    address_province varchar(50) NOT NULL,
    address_postal_code char(6) NOT NULL,
    contact_email varchar(50) NOT NULL,
    manager_sin char(9) NOT NULL,
    name varchar(100) NOT NULL,
    CONSTRAINT hotel_pkey PRIMARY KEY (hotel_num, chain_id),
    CONSTRAINT fk_hotel_chain_id FOREIGN KEY (chain_id)
    REFERENCES hotel_management.hotel_chain(chain_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_hotel_manager_sin CHECK (length(manager_sin) = 9 AND manager_sin ~ '^[0-9]{9}$'),
    CONSTRAINT chk_hotel_rating CHECK (rating >= 0 AND rating <= 5),
    CONSTRAINT chk_address_postal_code CHECK (address_postal_code ~ '^[A-Za-z][0-9][A-Za-z][0-9][A-Za-z][0-9]$')
);

INSERT INTO hotel_management.hotel (hotel_num, chain_id, rating, address_street_number, address_street_name, address_street_apt_number, address_city, address_province, address_postal_code, contact_email, manager_sin, name) VALUES
(1, 1, 4, '123', 'Wellington Street', NULL, 'Ottawa', 'Ontario', 'K1P5A1', 'ottawa@sheraton.ca', '100000011', 'Sheraton Ottawa'),
(2, 1, 3, '456', 'March Road', NULL, 'Kanata', 'Ontario', 'K2K2R2', 'kanata@sheraton.ca', '100000012', 'Sheraton Kanata'),
(3, 1, 5, '789', 'Strandherd Drive', NULL, 'Barrhaven', 'Ontario', 'K2J4V5', 'barrhaven@sheraton.ca', '100000013', 'Sheraton Barrhaven'),
(4, 1, 3, '101', 'St Joseph Blvd', NULL, 'Orleans', 'Ontario', 'K1C1T1', 'orleans@sheraton.ca', '100000014', 'Sheraton Orleans'),
(5, 1, 4, '202', 'Hunt Club Road', NULL, 'Nepean', 'Ontario', 'K2E1A1', 'nepean@sheraton.ca', '100000015', 'Sheraton Nepean'),
(6, 1, 5, '303', 'Sussex Drive', NULL, 'Ottawa', 'Ontario', 'K1N1G8', 'sussex@sheraton.ca', '100000016', 'Sheraton ByWard'),
(7, 1, 3, '404', 'Elgin Street', NULL, 'Ottawa', 'Ontario', 'K2P1L4', 'elgin@sheraton.ca', '100000017', 'Sheraton Elgin'),
(8, 1, 4, '505', 'Bank Street', NULL, 'Ottawa', 'Ontario', 'K1S3W7', 'bank@sheraton.ca', '100000018', 'Sheraton Glebe'),
(1, 2, 4, '150', 'Wellington Street', NULL, 'Ottawa', 'Ontario', 'K1P5A2', 'ottawa@marriott.ca', '100000021', 'Marriott Ottawa'),
(2, 2, 3, '460', 'March Road', NULL, 'Kanata', 'Ontario', 'K2K2R3', 'kanata@marriott.ca', '100000022', 'Marriott Kanata'),
(3, 2, 2, '790', 'Strandherd Drive', NULL, 'Barrhaven', 'Ontario', 'K2J4V6', 'barrhaven@marriott.ca', '100000023', 'Marriott Barrhaven'),
(4, 2, 4, '102', 'St Joseph Blvd', NULL, 'Orleans', 'Ontario', 'K1C1T2', 'orleans@marriott.ca', '100000024', 'Marriott Orleans'),
(5, 2, 3, '203', 'Hunt Club Road', NULL, 'Nepean', 'Ontario', 'K2E1A2', 'nepean@marriott.ca', '100000025', 'Marriott Nepean'),
(6, 2, 2, '304', 'Sussex Drive', NULL, 'Ottawa', 'Ontario', 'K1N1G9', 'sussex@marriott.ca', '100000026', 'Marriott ByWard'),
(7, 2, 4, '405', 'Elgin Street', NULL, 'Ottawa', 'Ontario', 'K2P1L5', 'elgin@marriott.ca', '100000027', 'Marriott Elgin'),
(8, 2, 3, '506', 'Bank Street', NULL, 'Ottawa', 'Ontario', 'K1S3W8', 'bank@marriott.ca', '100000028', 'Marriott Glebe'),
(1, 3, 3, '10', 'Queen Street', NULL, 'Ottawa', 'Ontario', 'K1P5C3', 'ottawa@holidayinn.ca', '100000031', 'Holiday Inn Ottawa'),
(2, 3, 2, '20', 'Terry Fox Dr', NULL, 'Kanata', 'Ontario', 'K2K2V5', 'kanata@holidayinn.ca', '100000032', 'Holiday Inn Kanata'),
(3, 3, 1, '30', 'Woodroffe Ave', NULL, 'Barrhaven', 'Ontario', 'K2J4V7', 'barrhaven@holidayinn.ca', '100000033', 'Holiday Inn Barrhaven'),
(4, 3, 3, '40', 'Innes Road', NULL, 'Orleans', 'Ontario', 'K1C1T3', 'orleans@holidayinn.ca', '100000034', 'Holiday Inn Orleans'),
(5, 3, 2, '50', 'Merivale Road', NULL, 'Nepean', 'Ontario', 'K2E1A3', 'nepean@holidayinn.ca', '100000035', 'Holiday Inn Nepean'),
(6, 3, 1, '60', 'Dalhousie St', NULL, 'Ottawa', 'Ontario', 'K1N1H1', 'dalhousie@holidayinn.ca', '100000036', 'Holiday Inn ByWard'),
(7, 3, 3, '70', 'Somerset St', NULL, 'Ottawa', 'Ontario', 'K2P1L6', 'somerset@holidayinn.ca', '100000037', 'Holiday Inn Centretown'),
(8, 3, 2, '80', 'Bronson Ave', NULL, 'Ottawa', 'Ontario', 'K1S3W9', 'bronson@holidayinn.ca', '100000038', 'Holiday Inn Glebe'),
(1, 4, 5, '525', 'Legget Drive', NULL, 'Kanata', 'Ontario', 'K2K2W2', 'kanata@brookstreet.ca', '100000041', 'Brookstreet Main'),
(2, 4, 4, '55', 'Wellington Street', NULL, 'Ottawa', 'Ontario', 'K1P5C4', 'ottawa@brookstreet.ca', '100000042', 'Brookstreet Ottawa'),
(3, 4, 3, '65', 'Fallowfield Rd', NULL, 'Barrhaven', 'Ontario', 'K2J4V8', 'barrhaven@brookstreet.ca', '100000043', 'Brookstreet Barrhaven'),
(4, 4, 5, '75', 'Tenth Line Rd', NULL, 'Orleans', 'Ontario', 'K1C1T4', 'orleans@brookstreet.ca', '100000044', 'Brookstreet Orleans'),
(5, 4, 4, '85', 'Baseline Road', NULL, 'Nepean', 'Ontario', 'K2E1A4', 'nepean@brookstreet.ca', '100000045', 'Brookstreet Nepean'),
(6, 4, 3, '95', 'Murray Street', NULL, 'Ottawa', 'Ontario', 'K1N1H2', 'murray@brookstreet.ca', '100000046', 'Brookstreet ByWard'),
(7, 4, 5, '105', 'MacLaren St', NULL, 'Ottawa', 'Ontario', 'K2P1L7', 'maclaren@brookstreet.ca', '100000047', 'Brookstreet Centretown'),
(8, 4, 4, '115', 'Sunnyside Ave', NULL, 'Ottawa', 'Ontario', 'K1S3X1', 'sunnyside@brookstreet.ca', '100000048', 'Brookstreet South'),
(1, 5, 5, '1', 'Rideau Street', NULL, 'Ottawa', 'Ontario', 'K1N8S7', 'laurier@fairmont.ca', '100000051', 'Fairmont Chateau Laurier'),
(2, 5, 4, '15', 'Eagleson Road', NULL, 'Kanata', 'Ontario', 'K2K2W3', 'kanata@fairmont.ca', '100000052', 'Fairmont Kanata'),
(3, 5, 3, '25', 'Greenbank Rd', NULL, 'Barrhaven', 'Ontario', 'K2J4V9', 'barrhaven@fairmont.ca', '100000053', 'Fairmont Barrhaven'),
(4, 5, 5, '35', 'Trim Road', NULL, 'Orleans', 'Ontario', 'K1C1T5', 'orleans@fairmont.ca', '100000054', 'Fairmont Orleans'),
(5, 5, 4, '45', 'Prince of Wales', NULL, 'Nepean', 'Ontario', 'K2E1A5', 'nepean@fairmont.ca', '100000055', 'Fairmont Nepean'),
(6, 5, 3, '55', 'Clarence St', NULL, 'Ottawa', 'Ontario', 'K1N1H3', 'clarence@fairmont.ca', '100000056', 'Fairmont ByWard'),
(7, 5, 5, '65', 'O''Connor St', NULL, 'Ottawa', 'Ontario', 'K2P1L8', 'oconnor@fairmont.ca', '100000057', 'Fairmont Centretown'),
(8, 5, 4, '75', 'Carling Ave', NULL, 'Ottawa', 'Ontario', 'K1S3X2', 'carling@fairmont.ca', '100000058', 'Fairmont West');

CREATE TABLE hotel_management.room (
    room_num integer NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,
    price numeric(10,2) NOT NULL,
    capacity integer NOT NULL,
    view_type varchar(50) NOT NULL,
    is_extendable boolean NOT NULL,
    CONSTRAINT room_pkey PRIMARY KEY (room_num, hotel_num, chain_id),
    CONSTRAINT fk_room_hotel FOREIGN KEY (hotel_num, chain_id)
    REFERENCES hotel_management.hotel(hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_room_capacity CHECK (capacity > 0),
    CONSTRAINT chk_room_price CHECK (price >= 0),
    CONSTRAINT chk_room_view_type CHECK (view_type IN ('Sea View', 'Garden View'))
);

INSERT INTO hotel_management.room (room_num, hotel_num, chain_id, price, capacity, view_type, is_extendable)
SELECT
    r.room_num, h.hotel_num, h.chain_id,
    (100.00 + (r.capacity * 50.00)),
    r.capacity,
    CASE WHEN r.room_num % 2 = 0 THEN 'Sea View' ELSE 'Garden View' END,
    true
FROM hotel_management.hotel h
         CROSS JOIN (
    VALUES (101, 1), (102, 2), (103, 3), (104, 4), (105, 5)
) AS r(room_num, capacity);


CREATE TABLE hotel_management.chain_contact_emails (
    chain_id integer NOT NULL,
    email varchar(50) NOT NULL,

    CONSTRAINT chain_contact_emails_pkey PRIMARY KEY (chain_id, email),
    CONSTRAINT fk_chain_contact_emails_chain_id FOREIGN KEY (chain_id)
    REFERENCES hotel_management.hotel_chain(chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.chain_contact_emails VALUES (1, 'contact@sheraton.ca');
INSERT INTO hotel_management.chain_contact_emails VALUES (2, 'contact@marriott.ca');
INSERT INTO hotel_management.chain_contact_emails VALUES (3, 'contact@holidayinn.ca');
INSERT INTO hotel_management.chain_contact_emails VALUES (4, 'contact@brookstreet.ca');
INSERT INTO hotel_management.chain_contact_emails VALUES (5, 'contact@fairmont.ca');


CREATE TABLE hotel_management.chain_phone_numbers (
    chain_id integer NOT NULL,
    phone_number char(10) NOT NULL,

    CONSTRAINT chain_phone_numbers_pkey PRIMARY KEY (chain_id, phone_number),
    CONSTRAINT fk_chain_phone_numbers_chain_id FOREIGN KEY (chain_id)
    REFERENCES hotel_management.hotel_chain(chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.chain_phone_numbers VALUES (1, '6135550001');
INSERT INTO hotel_management.chain_phone_numbers VALUES (2, '6135550002');
INSERT INTO hotel_management.chain_phone_numbers VALUES (3, '6135550003');
INSERT INTO hotel_management.chain_phone_numbers VALUES (4, '6135550004');
INSERT INTO hotel_management.chain_phone_numbers VALUES (5, '6135550005');


CREATE TABLE hotel_management.hotel_phone_numbers (
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,
    phone_number char(10) NOT NULL,

    CONSTRAINT chk_hotel_phone_numbers_phone_number CHECK (length(phone_number) = 10 AND phone_number ~ '^[0-9]{10}$'),
    CONSTRAINT hotel_phone_numbers_pkey PRIMARY KEY (hotel_num, chain_id, phone_number),
    CONSTRAINT fk_hotel_phone_numbers_hotel_num_chain_id FOREIGN KEY (hotel_num, chain_id)
    REFERENCES hotel_management.hotel(hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.hotel_phone_numbers (hotel_num, chain_id, phone_number)
SELECT hotel_num, chain_id, '6135550000'
FROM hotel_management.hotel;

CREATE TABLE hotel_management.customer (
    customer_id SERIAL,
    id_type varchar(50) NOT NULL,
    id_num varchar(50) NOT NULL,
    first_name varchar(50) NOT NULL,
    middle_name varchar(50),
    last_name varchar(50) NOT NULL,
    address_street_number varchar(10) NOT NULL,
    address_street_name varchar(100) NOT NULL,
    address_street_apt_number varchar(10),
    address_city varchar(50) NOT NULL,
    address_province varchar(50) NOT NULL,
    address_postal_code char(6) NOT NULL,
    date_of_registration date NOT NULL,

    CONSTRAINT chk_customer_address_postal_code CHECK (address_postal_code ~ '^[A-Za-z][0-9][A-Za-z][0-9][A-Za-z][0-9]$'),
    CONSTRAINT chk_customer_id_type CHECK (id_type IN ('SSN', 'SIN', 'Drivers License', 'Passport')),
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id)
);

INSERT INTO hotel_management.customer (customer_id, id_type, id_num, first_name, middle_name, last_name, address_street_number, address_street_name, address_street_apt_number, address_city, address_province, address_postal_code, date_of_registration) VALUES
    (1, 'Passport', 'CA123456', 'Lionel', NULL, 'Messi', '10', 'Soccer Way', NULL, 'Ottawa', 'Ontario', 'K1A1A1', '2026-01-10'),
    (2, 'Drivers License', 'ON987654', 'Cristiano', NULL, 'Ronaldo', '7', 'Goal Ave', NULL, 'Kanata', 'Ontario', 'K2K2K2', '2026-02-15'),
    (3, 'Passport', 'CA111222', 'Sidney', NULL, 'Crosby', '87', 'Hockey St', NULL, 'Nepean', 'Ontario', 'K2E2E2', '2026-03-01'),
    (4, 'Drivers License', 'ON333444', 'Mark', NULL, 'Stone', '61', 'Puck Drive', NULL, 'Barrhaven', 'Ontario', 'K2J2J2', '2026-03-20');

CREATE TABLE hotel_management.employee (
    sin char(9) NOT NULL,
    first_name varchar(50) NOT NULL,
    middle_name varchar(50),
    last_name varchar(50) NOT NULL,
    address_street_number varchar(10) NOT NULL,
    address_street_name varchar(100) NOT NULL,
    address_street_apt_number varchar(10),
    address_city varchar(50) NOT NULL,
    address_province varchar(50) NOT NULL,
    address_postal_code char(6) NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,

    CONSTRAINT chk_employee_address_postal_code CHECK (address_postal_code ~ '^[A-Za-z][0-9][A-Za-z][0-9][A-Za-z][0-9]$'),
    CONSTRAINT employee_pkey PRIMARY KEY (sin),
    CONSTRAINT fk_employee_hotel_num_chain_id FOREIGN KEY (hotel_num, chain_id)
    REFERENCES hotel_management.hotel(hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.employee (sin, first_name, middle_name, last_name, address_street_number, address_street_name, address_street_apt_number, address_city, address_province, address_postal_code, hotel_num, chain_id) VALUES

('100000011', 'Abdul', NULL, 'Rasool', '10', 'Main St', NULL, 'Ottawa', 'Ontario', 'K1A0A1', 1, 1),
('100000012', 'Daniel', NULL, 'Sohrabi', '11', 'Main St', NULL, 'Ottawa', 'Ontario', 'K1A0A1', 2, 1),
('100000013', 'Verana', NULL, 'Kantere', '12', 'Main St', NULL, 'Ottawa', 'Ontario', 'K1A0A1', 3, 1),
('100000014', 'John', NULL, 'Doe', '13', 'Main St', NULL, 'Ottawa', 'Ontario', 'K1A0A1', 4, 1),
('200000001', 'Sarah', NULL, 'Connor', '100', 'Work St', '1A', 'Ottawa', 'Ontario', 'K2P1L4', 1, 1),
('200000002', 'Emily', NULL, 'Blunt', '101', 'Work St', '2B', 'Ottawa', 'Ontario', 'K2P1L4', 2, 1),
('200000003', 'Jessica', NULL, 'Alba', '102', 'Work St', '3C', 'Ottawa', 'Ontario', 'K2P1L4', 1, 2),
('200000004', 'Michael', NULL, 'Scott', '103', 'Work St', '4D', 'Kanata', 'Ontario', 'K2K2K2', 1, 4),
('200000005', 'Jim', NULL, 'Halpert', '104', 'Work St', '5E', 'Ottawa', 'Ontario', 'K1N8S7', 1, 5);

--Generating arbitrary managers for all hotels
INSERT INTO hotel_management.employee (sin, first_name, middle_name, last_name, address_street_number, address_street_name, address_street_apt_number, address_city, address_province, address_postal_code, hotel_num, chain_id)
SELECT
    manager_sin, 'Hotel', NULL, 'Manager', '99', 'Work St', NULL, 'Ottawa', 'Ontario', 'K1A0A2', hotel_num, chain_id
FROM hotel_management.hotel
WHERE manager_sin NOT IN ('100000011', '100000012', '100000013', '100000014');

CREATE TABLE hotel_management.employee_role (
    sin char(9) NOT NULL,
    role varchar(50) NOT NULL,

    CONSTRAINT employee_role_pkey PRIMARY KEY (sin, role),
    CONSTRAINT fk_employee_role_sin FOREIGN KEY (sin)
    REFERENCES hotel_management.employee(sin) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.employee_role (sin, role) VALUES
('100000011', 'Manager'),
('100000012', 'Manager'),
('100000013', 'Manager'),
('100000014', 'Manager'),
('200000001', 'Front Desk Clerk'),
('200000002', 'Housekeeping'),
('200000003', 'Concierge'),
('200000004', 'Valet'),
('200000005', 'Room Service');

INSERT INTO hotel_management.employee_role (sin, role)
SELECT sin, 'Manager' FROM hotel_management.employee
WHERE sin NOT IN (
    '100000011', '100000012', '100000013', '100000014',
    '200000001', '200000002', '200000003', '200000004', '200000005'
);


CREATE TABLE hotel_management.room_amenities (
    room_num integer NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,
    amenity text NOT NULL,

    CONSTRAINT room_amenities_pkey PRIMARY KEY (room_num, hotel_num, chain_id, amenity),
    CONSTRAINT fk_room_amenities_room FOREIGN KEY (room_num, hotel_num, chain_id)
    REFERENCES hotel_management.room(room_num, hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.room_amenities VALUES (101, 2, 1, 'Free High-Speed WiFi');
INSERT INTO hotel_management.room_amenities VALUES (102, 2, 1, 'Free High-Speed WiFi');


CREATE TABLE hotel_management.room_problems (
    room_num integer NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,
    problem text NOT NULL,

    CONSTRAINT room_problems_pkey PRIMARY KEY (room_num, hotel_num, chain_id, problem),
    CONSTRAINT fk_room_problems_room FOREIGN KEY (room_num, hotel_num, chain_id)
    REFERENCES hotel_management.room(room_num, hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.room_problems VALUES (102, 2, 2, 'Shower drain is slow.');


CREATE TABLE hotel_management.booking (
    booking_id SERIAL NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    customer_id integer NOT NULL,
    room_num integer NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,

    CONSTRAINT chk_booking_duration CHECK (end_date >= start_date + interval '1 day'),
    CONSTRAINT chk_booking_start_date_end_date CHECK (start_date < end_date),
    CONSTRAINT booking_pkey PRIMARY KEY (booking_id),
    CONSTRAINT fk_booking_customer_id FOREIGN KEY (customer_id)
    REFERENCES hotel_management.customer(customer_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_booking_room_num_hotel_num_chain_id FOREIGN KEY (room_num, hotel_num, chain_id)
    REFERENCES hotel_management.room(room_num, hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO hotel_management.booking (start_date, end_date, customer_id, room_num, hotel_num, chain_id) VALUES
    ('2026-04-05', '2026-04-12', 2, 103, 2, 2),
    ('2026-04-01', '2026-04-10', 3, 104, 3, 3),
    ('2026-04-07', '2026-04-20', 4, 101, 1, 4),
    ('2026-04-08', '2026-04-15', 1, 105, 2, 5),
    ('2026-04-06', '2026-04-09', 2, 102, 3, 1);

CREATE TABLE hotel_management.renting (
    renting_id SERIAL NOT NULL,
    has_paid boolean NOT NULL,
    checkin_date date NOT NULL,
    checkout_date date NOT NULL,
    employee_sin char(9) NOT NULL,
    customer_id integer NOT NULL,
    room_num integer NOT NULL,
    hotel_num integer NOT NULL,
    chain_id integer NOT NULL,


    CONSTRAINT chk_renting_checkin_date_checkout_date CHECK (checkin_date < checkout_date),
    CONSTRAINT renting_pkey PRIMARY KEY (renting_id),
    CONSTRAINT fk_renting_customer_id FOREIGN KEY (customer_id)
    REFERENCES hotel_management.customer(customer_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_renting_employee_sin FOREIGN KEY (employee_sin)
    REFERENCES hotel_management.employee(sin) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_renting_room_num_hotel_num_chain_id FOREIGN KEY (room_num, hotel_num, chain_id)
    REFERENCES hotel_management.room(room_num, hotel_num, chain_id) ON DELETE CASCADE ON UPDATE CASCADE
);


INSERT INTO hotel_management.renting (has_paid, checkin_date, checkout_date, employee_sin, customer_id, room_num, hotel_num, chain_id) VALUES
    (true, '2026-04-05', '2026-04-10', '200000001', 1, 101, 1, 1),
    (true, '2026-04-06', '2026-04-09', '100000012', 2, 102, 2, 1),
    (true, '2026-04-01', '2026-04-15', '200000005', 3, 105, 1, 5),
    (true, '2026-04-07', '2026-04-12', '100000014', 4, 103, 4, 1),
    (true, '2026-04-07', '2026-04-14', '100000011', 1, 104, 1, 1);

CREATE TABLE hotel_management.renting_booking (
    booking_id integer NOT NULL,
    renting_id integer NOT NULL,

    CONSTRAINT renting_booking_pkey PRIMARY KEY (booking_id, renting_id),
    CONSTRAINT fk_renting_booking_booking_id FOREIGN KEY (booking_id)
    REFERENCES hotel_management.booking(booking_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_renting_booking_renting_id FOREIGN KEY (renting_id)
    REFERENCES hotel_management.renting(renting_id) ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE hotel_management.archive (
    archive_id SERIAL NOT NULL,
    type varchar(50) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    customer_first_name varchar(50) NOT NULL,
    customer_middle_name varchar(50),
    customer_last_name varchar(50) NOT NULL,
    chain_id integer NOT NULL,
    hotel_num integer NOT NULL,
    room_num integer NOT NULL,

    CONSTRAINT archive_pkey PRIMARY KEY (archive_id)
);

INSERT INTO hotel_management.archive VALUES (15, 'booking', '2026-04-02', '2026-04-30', 'Lionel', NULL, 'Messi', 1, 1, 105);
INSERT INTO hotel_management.archive VALUES (16, 'renting', '2026-04-02', '2026-04-30', 'Lionel', NULL, 'Messi', 1, 1, 105);
INSERT INTO hotel_management.archive VALUES (17, 'booking', '2026-04-09', '2026-04-30', 'Mark', NULL, 'Stone', 1, 1, 105);

