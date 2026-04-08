CREATE INDEX index_hotel_city ON hotel_management.hotel(address_city);

CREATE INDEX index_booking_overlap ON hotel_management.booking(chain_id, hotel_num, room_num, start_date, end_date);

CREATE INDEX index_renting_overlap ON hotel_management.renting(chain_id, hotel_num, room_num, checkin_date, checkout_date);
