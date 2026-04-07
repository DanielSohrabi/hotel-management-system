package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RoomService {

    /**
     * Method to get all rooms for a specific hotel from the database
     *
     * @param hotelNum hotel number to filter rooms by
     * @param chainId chain id to filter rooms by
     * @return List of rooms from database
     * @throws Exception when trying to connect to database
     */
    public List<Room> getRoomsByHotel(int hotelNum, int chainId) throws Exception {

        // sql query
        String sql = "SELECT room_num, hotel_num, chain_id, price, capacity, view_type, is_extendable " +
                "FROM hotel_management.room WHERE hotel_num = " + hotelNum + " AND chain_id = " + chainId;
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all rooms retrieved from database
        List<Room> rooms = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // iterate through the result set
            while (rs.next()) {
                // create new room object
                Room room = new Room(
                        rs.getInt("room_num"),
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id"),
                        rs.getFloat("price"),
                        rs.getInt("capacity"),
                        rs.getString("view_type"),
                        rs.getBoolean("is_extendable")
                );

                rooms.add(room);
            }

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the rooms retrieved from database
            return rooms;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }


    /**
     * Method to get list of all room capacities
     *
     * @return List of grades from database
     * @throws Exception when trying to connect to database
     */
    public List<Integer> getRoomCapacities() throws Exception {

        String sql = "SELECT DISTINCT capacity FROM hotel_management.room ORDER BY capacity ASC";

        ConnectionDB db = new ConnectionDB();

        List<Integer> roomCapacities = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                int capacity = rs.getInt("capacity");

                roomCapacities.add(capacity);
            }
            rs.close();
            stmt.close();
            con.close();
            db.close();
            return roomCapacities;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public int createRoom(Room room) throws Exception {

        String sql = "INSERT INTO hotel_management.room (room_num, hotel_num, chain_id, price, capacity, view_type, is_extendable) VALUES (" +
                room.getRoomNum() + ", " +
                room.getHotelNum() + ", " +
                room.getChainId() + ", " +
                room.getPrice() + ", " +
                room.getCapacity() + ", '" +
                room.getViewType() + "', " +
                room.getIsExtendable() + ")";

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return 1;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    public String updateRoom(Room room) throws Exception {

        String sql = "UPDATE hotel_management.room SET " +
                "price = " + room.getPrice() + ", " +
                "capacity = " + room.getCapacity() + ", " +
                "view_type = '" + room.getViewType() + "', " +
                "is_extendable = " + room.getIsExtendable() + " " +
                "WHERE room_num = " + room.getRoomNum() +
                " AND hotel_num = " + room.getHotelNum() +
                " AND chain_id = " + room.getChainId();

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Room successfully updated!";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    public String deleteRoom(int roomNum, int hotelNum, int chainId) throws Exception {

        String sql = "DELETE FROM hotel_management.room WHERE room_num = " +
                roomNum + " AND hotel_num = " + hotelNum +
                " AND chain_id = " + chainId;

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Room successfully deleted!";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }



}