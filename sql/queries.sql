--SAMPLE QUERIES THAT CAN BE RUN ON THE DATABASE

--All hotels and hotel chains that have more than 3 star ratings
SELECT hotel_chain.name as chain_name, hotel.name as hotel_name, address_street_name, address_street_number, address_city, address_province, address_postal_code contact_email, rating
FROM (hotel_management.hotel_chain JOIN hotel_management.hotel ON hotel_chain.chain_id = hotel.chain_id)
WHERE rating > 3

--The hotel rooms with the cheapest price
SELECT hotel.name, rating, room_num, capacity, view_type, is_extendable, price
FROM (hotel_management.hotel NATURAL JOIN hotel_management.room)
WHERE price = (SELECT MIN(price) from hotel_management.room)

--All cities with hotels
SELECT DISTINCT address_city
FROM hotel_management.hotel

--All bookings at the hotel an employee works at after a certain date
SELECT start_date, end_date, room_num
FROM (hotel_management.booking NATURAL JOIN hotel_management.hotel)
WHERE start_date >= '2026-04-05' AND (hotel_num, chain_id) IN (SELECT hotel_num, chain_id
                                                                FROM hotel_management.employee
                                                                WHERE sin = '100000011')