package com.demo.services;

import com.demo.objects.Booking;
import com.demo.ConnectionDB;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookingService {

    /**
     * Method to get all bookings for a specific hotel from the database
     *
     * @param hotelNum hotel number to filter bookings by
     * @param chainId chain id to filter bookings by
     * @return List of bookings from database
     */
    public List<Booking> getBookingsByHotel(int hotelNum, int chainId) throws Exception {

        String sql = "SELECT booking_id, start_date, end_date, customer_id, room_num, hotel_num, chain_id " +
                "FROM hotel_management.booking WHERE hotel_num = " + hotelNum + " AND chain_id = " + chainId;
        ConnectionDB db = new ConnectionDB();

        List<Booking> bookings = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking(
                        rs.getInt("booking_id"),
                        rs.getDate("start_date"),
                        rs.getDate("end_date"),
                        rs.getInt("customer_id"),
                        rs.getInt("room_num"),
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id")
                );

                bookings.add(booking);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return bookings;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to get a booking by its id
     *
     * @param bookingId id to search for
     * @return List of bookings from database
     */
    public Booking getBookingById(int bookingId) throws Exception {

        String sql = "SELECT booking_id, start_date, end_date, customer_id, room_num, hotel_num, chain_id " +
                "FROM hotel_management.booking WHERE booking_id = " + bookingId;
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Booking booking = new Booking(
                        rs.getInt("booking_id"),
                        rs.getDate("start_date"),
                        rs.getDate("end_date"),
                        rs.getInt("customer_id"),
                        rs.getInt("room_num"),
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id")
                );
                rs.close();
                stmt.close();
                con.close();
                db.close();
                return booking;
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();
            return null;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to create a new booking in the database
     *
     * @param booking object to be inserted into database
     * @return generated booking_id from database
     * @throws Exception when trying to connect to database
     */
    public Integer createBooking(Booking booking) throws Exception {

        String sql = "INSERT INTO hotel_management.booking (start_date, end_date, customer_id, room_num, hotel_num, chain_id) " +
                "VALUES (?, ?, ?, ?, ?, ?) RETURNING booking_id";

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.setDate(1, booking.getStartDate());
            stmt.setDate(2, booking.getEndDate());
            stmt.setInt(3, booking.getCustomerId());
            stmt.setInt(4, booking.getRoomNum());
            stmt.setInt(5, booking.getHotelNum());
            stmt.setInt(6, booking.getChainId());

            ResultSet rs = stmt.executeQuery();

            rs.next();
            Integer bookingId = rs.getInt("booking_id");

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return bookingId;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }
}