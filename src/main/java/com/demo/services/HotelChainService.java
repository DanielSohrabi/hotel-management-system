package com.demo.services;

import com.demo.ConnectionDB;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HotelChainService {

    /**
     * Method to get all hotel chain names from the database
     *
     * @return List of hotel chain names
     * @throws Exception when trying to connect to database
     */
    public List<String> getHotelChainNames() throws Exception {

        String sql = "SELECT DISTINCT name FROM hotel_management.hotel_chain ORDER BY name DESC";
        ConnectionDB db = new ConnectionDB();

        List<String> names = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                String name = rs.getString("name");
                names.add(name);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();
            return names;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

}
