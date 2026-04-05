package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class RentingBookingService {

    /**
     * Method to create a new renting_booking in the database
     *
     * @param rentingBooking rentingBooking object to be inserted into database
     * @return string returned that states if the renting_booking was created or not
     * @throws Exception when trying to connect to database
     */
    public String createRentingBooking(RentingBooking rentingBooking) throws Exception {

        // sql query
        String sql = "INSERT INTO hotel_management.renting_booking (booking_id, renting_id) " +
                "VALUES (" +
                rentingBooking.getBookingId() + ", " +
                rentingBooking.getRentingId() + ")";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // execute the query
            stmt.executeUpdate();

            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return success message
            return "RentingBooking successfully created!";
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }
    public boolean isBookingRented(int bookingId) throws Exception {

        String sql = "SELECT booking_id FROM hotel_management.renting_booking WHERE booking_id = " + bookingId;
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            boolean exists = rs.next();

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return exists;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

}