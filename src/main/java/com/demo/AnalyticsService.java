package com.demo;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AnalyticsService {


    /**
     * Method to get all grades from the database
     *
     * @return List of grades from database
     * @throws Exception when trying to connect to database
     */
    public List<RoomsByArea> getAvailableRoomsByArea() throws Exception {

        // sql query
        String sql = "SELECT * FROM hotel_management.available_rooms_per_area";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all grades retrieved from database
        List<RoomsByArea> roomsByArea = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();


            // iterate through the result set
            while (rs.next()) {
                // create new grade object
                RoomsByArea room = new RoomsByArea(
                        rs.getString("area"),
                        rs.getInt("total_available_rooms")
                );

                roomsByArea.add(room);
            }

            //close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the grades retrieved from database
            return roomsByArea;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public List<HotelCapacity> getHotelCapacity() throws Exception {

        // sql query
        String sql = "SELECT * FROM hotel_management.hotel_capacity";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all grades retrieved from database
        List<HotelCapacity> hotelCapacity = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();


            // iterate through the result set
            while (rs.next()) {
                // create new grade object
                HotelCapacity hotel = new HotelCapacity(
                        rs.getInt("chain_id"),
                        rs.getInt("hotel_num"),
                        rs.getString("name"),
                        rs.getInt("total_capacity")
                );

                hotelCapacity.add(hotel);
            }

            //close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the grades retrieved from database
            return hotelCapacity;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

}
