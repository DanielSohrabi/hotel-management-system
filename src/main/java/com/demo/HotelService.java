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

    public Hotel getHotelById(int hotelNum, int chainId) throws Exception {

        String sql = "SELECT hotel_num, chain_id, rating, num_rooms, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, contact_email, manager_sin, name " +
                "FROM hotel_management.hotel " +
                "WHERE hotel_num = " + hotelNum + " AND chain_id = " + chainId;

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Hotel hotel = new Hotel(
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id"),
                        rs.getInt("rating"),
                        rs.getInt("num_rooms"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getString("contact_email"),
                        rs.getString("manager_sin"),
                        rs.getString("name")
                );

                rs.close();
                stmt.close();
                con.close();
                db.close();

                return hotel;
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

    public int createHotel(Hotel hotel) throws Exception {

        String sql = "INSERT INTO hotel_management.hotel (hotel_num, chain_id, rating, num_rooms, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, contact_email, manager_sin, name) VALUES (" +
                hotel.getHotelNum() + ", " +
                hotel.getChainId() + ", " +
                hotel.getRating() + ", " +
                hotel.getNumRooms() + ", '" +
                hotel.getAddressStreetNumber() + "', '" +
                hotel.getAddressStreetName() + "', '" +
                hotel.getAddressStreetAptNumber() + "', '" +
                hotel.getAddressCity() + "', '" +
                hotel.getAddressProvince() + "', '" +
                hotel.getAddressPostalCode() + "', '" +
                hotel.getContactEmail() + "', '" +
                hotel.getManagerSin() + "', '" +
                hotel.getName() + "')";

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

    public List<Hotel> getHotelsByChain(int chainId) throws Exception {

        // sql query
        String sql = "SELECT hotel_num, chain_id, rating, num_rooms, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, contact_email, manager_sin, name " +
                "FROM hotel_management.hotel WHERE chain_id = " + chainId;

        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all hotels retrieved from database
        List<Hotel> hotels = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // iterate through the result set
            while (rs.next()) {
                // create new hotel object
                Hotel hotel = new Hotel(
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id"),
                        rs.getInt("rating"),
                        rs.getInt("num_rooms"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getString("contact_email"),
                        rs.getString("manager_sin"),
                        rs.getString("name")
                );

                hotels.add(hotel);
            }

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the hotels retrieved from database
            return hotels;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public String updateHotel(int hotelNum, int chainId, int rating, int numRooms,
                              String streetNumber, String streetName, String aptNumber,
                              String city, String province, String postalCode,
                              String contactEmail, String managerSin, String name) throws Exception {

        // SQL query
        String sql = "UPDATE hotel_management.hotel SET " +
                "rating = " + rating + ", " +
                "num_rooms = " + numRooms + ", " +
                "address_street_number = '" + streetNumber + "', " +
                "address_street_name = '" + streetName + "', " +
                "address_street_apt_number = '" + aptNumber + "', " +
                "address_city = '" + city + "', " +
                "address_province = '" + province + "', " +
                "address_postal_code = '" + postalCode + "', " +
                "contact_email = '" + contactEmail + "', " +
                "manager_sin = '" + managerSin + "', " +
                "name = '" + name + "' " +
                "WHERE hotel_num = " + hotelNum + " AND chain_id = " + chainId;

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Hotel successfully updated!";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    public String deleteHotel(int hotelNum, int chainId) throws Exception {

        String sql = "DELETE FROM hotel_management.hotel WHERE hotel_num = " +
                hotelNum + " AND chain_id = " + chainId;

        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Hotel successfully deleted!";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }
}
