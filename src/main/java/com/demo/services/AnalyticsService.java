package com.demo.services;
import com.demo.ConnectionDB;
import com.demo.objects.HotelCapacity;
import com.demo.objects.RoomsByArea;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AnalyticsService {


    /**
     * Method to get all available rooms by area from the database
     *
     * @return List of available rooms by area from database
     * @throws Exception when trying to connect to database
     */
    public List<RoomsByArea> getAvailableRoomsByArea() throws Exception {

        String sql = "SELECT * FROM hotel_management.available_rooms_per_area";
        ConnectionDB db = new ConnectionDB();

        List<RoomsByArea> roomsByArea = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                RoomsByArea room = new RoomsByArea(
                        rs.getString("area"),
                        rs.getInt("total_available_rooms")
                );
                roomsByArea.add(room);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return roomsByArea;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    public List<HotelCapacity> getHotelCapacity() throws Exception {

        String sql = "SELECT * FROM hotel_management.hotel_capacity";
        ConnectionDB db = new ConnectionDB();

        List<HotelCapacity> hotelCapacity = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                HotelCapacity hotel = new HotelCapacity(
                        rs.getInt("chain_id"),
                        rs.getInt("hotel_num"),
                        rs.getString("name"),
                        rs.getInt("total_capacity")
                );

                hotelCapacity.add(hotel);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return hotelCapacity;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

}
