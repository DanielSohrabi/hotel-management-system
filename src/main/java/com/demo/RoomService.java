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




    /**
     * Method to dynamically get rooms based on user entered filters
     *
     * @return List of RoomSearchResult
     * @throws Exception when trying to connect to database
     */
    public List<RoomSearchResult> searchAvailableRooms(java.sql.Date requestedCheckin, java.sql.Date requestedCheckout, Integer capacity, String city, String hotelChain,
                                                       Integer rating, Integer minRooms, Integer maxRooms, Float minPrice, Float maxPrice) {
        List<RoomSearchResult> results = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT c.chain_id as chain_id, h.hotel_num as hotel_num, c.name AS hotel_chain_name, h.name AS hotel_name, rating, " +
                        "address_street_number, address_street_name, address_city, " +
                        "address_province, address_postal_code, room_num, capacity, price " +
                        "FROM hotel_management.room r " +
                        "JOIN hotel_management.hotel h ON r.hotel_num = h.hotel_num AND r.chain_id = h.chain_id " +
                        "JOIN hotel_management.hotel_chain c ON h.chain_id = c.chain_id " +
                        "WHERE 1=1 " +

                        // Exclude rooms with overlapping BOOKINGS
                        "AND NOT EXISTS (" +
                        "SELECT * FROM hotel_management.booking b " +
                        "WHERE b.room_num = r.room_num AND b.hotel_num = r.hotel_num AND b.chain_id = r.chain_id " +
                        "AND b.start_date < ? AND b.end_date > ?" +
                        ") " +

                        // Exclude rooms with overlapping RENTINGS (Walk-ins)
                        "AND NOT EXISTS (" +
                        "SELECT * FROM hotel_management.renting rt " +
                        "WHERE rt.room_num = r.room_num AND rt.hotel_num = r.hotel_num AND rt.chain_id = r.chain_id " +
                        "AND rt.checkin_date < ? AND rt.checkout_date > ?" +
                        ") "
        );

        List<Object> parameters = new ArrayList<>();

        parameters.add(requestedCheckout);
        parameters.add(requestedCheckin);
        parameters.add(requestedCheckout);
        parameters.add(requestedCheckin);

        if (capacity != null) {
            sql.append(" AND r.capacity = ? ");
            parameters.add(capacity);
        }

        if (city != null && !city.trim().isEmpty()) {
            sql.append(" AND h.address_city = ? ");
            parameters.add(city);
        }

        if (hotelChain != null && !hotelChain.trim().isEmpty()) {
            sql.append(" AND c.name = ? ");
            parameters.add(hotelChain);
        }

        if (rating != null) {
            sql.append(" AND h.rating = ? ");
            parameters.add(rating);
        }

        if (minPrice != null && minPrice > 0) {
            sql.append(" AND r.price >= ? ");
            parameters.add(minPrice);
        }

        if (maxPrice != null && maxPrice > 0) {
            sql.append(" AND r.price <= ? ");
            parameters.add(maxPrice);
        }

        if (minRooms != null && minRooms > 0) {
            sql.append(" AND (SELECT COUNT(*) FROM hotel_management.room r2 WHERE r2.hotel_num = h.hotel_num AND r2.chain_id = h.chain_id) >= ? ");
            parameters.add(minRooms);
        }

        if (maxRooms != null && maxRooms > 0) {
            sql.append(" AND (SELECT COUNT(*) FROM hotel_management.room r2 WHERE r2.hotel_num = h.hotel_num AND r2.chain_id = h.chain_id) <= ? ");
            parameters.add(maxRooms);
        }

        ConnectionDB db = new ConnectionDB();


        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql.toString());

            for (int i = 0; i < parameters.size(); i++) {
                stmt.setObject(i + 1, parameters.get(i));
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                RoomSearchResult room = new RoomSearchResult(
                        rs.getString("chain_id"),
                        rs.getString("hotel_num"),
                        rs.getString("hotel_chain_name"),
                        rs.getString("hotel_name"),
                        rs.getInt("rating"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getInt("room_num"),
                        rs.getInt("capacity"),
                        rs.getDouble("price")
                );
                results.add(room);
            }
            rs.close();
            stmt.close();
            con.close();
            db.close();
            return results;
        } catch (Exception e) {}

        return results;
    }

}