package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;


public class RoomService {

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
}
