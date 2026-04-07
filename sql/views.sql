CREATE VIEW hotel_management.available_rooms_per_area AS
SELECT
    hotel.address_city AS area,
    COUNT(*) AS total_available_rooms
FROM hotel_management.hotel NATURAL JOIN hotel_management.room
WHERE (room_num, hotel_num, chain_id) NOT IN (
    SELECT room_num, hotel_num, chain_id FROM hotel_management.booking
    WHERE CURRENT_DATE >= start_date AND CURRENT_DATE < end_date
    UNION
    SELECT room_num, hotel_num, chain_id FROM hotel_management.renting
    WHERE CURRENT_DATE >= checkin_date AND CURRENT_DATE < checkout_date
)
GROUP BY address_city;


CREATE VIEW hotel_management.hotel_capacity AS
SELECT
    chain_id,
    hotel_num,
    name,
    SUM(capacity) AS total_capacity
FROM hotel_management.hotel
         NATURAL JOIN hotel_management.room
GROUP BY chain_id, hotel_num, name;