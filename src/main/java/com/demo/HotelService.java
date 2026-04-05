package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HotelService {

    /**
     * Method to get all grades from the database
     *
     * @return List of grades from database
     * @throws Exception when trying to connect to database
     */
    public List<String> getCities() throws Exception {

        // sql query
        String sql = "SELECT DISTINCT address_city FROM hotel_management.hotel ORDER BY address_city DESC";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all grades retrieved from database
        List<String> cities = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();


            // iterate through the result set
            while (rs.next()) {
                // create new grade object
                String city = rs.getString("address_city");
                cities.add(city);
            }

            //close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the grades retrieved from database
            return cities;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

}
