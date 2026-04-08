package com.demo.services;

import com.demo.ConnectionDB;
import com.demo.objects.Hotel;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HotelService {

    /**
     * Method to get all cities where hotels are in
     *
     * @return List of cities from the database
     * @throws Exception when trying to connect to database
     */
    public List<String> getCities() throws Exception {

        String sql = "SELECT DISTINCT address_city FROM hotel_management.hotel ORDER BY address_city DESC";
        ConnectionDB db = new ConnectionDB();

        List<String> cities = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();


            while (rs.next()) {
                String city = rs.getString("address_city");
                cities.add(city);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return cities;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to get a hotel by its id
     *
     * @return Hotel
     * @throws Exception when trying to connect to database
     */

    public Hotel getHotelById(int hotelNum, int chainId) throws Exception {

        String sql = "SELECT hotel_num, chain_id, rating, " +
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

    /**
     * Method to create a hotel
     *
     * @return int the id of the hotel
     * @throws Exception when trying to connect to database
     */
    public int createHotel(Hotel hotel) throws Exception {

        String sql = "INSERT INTO hotel_management.hotel (hotel_num, chain_id, rating,  " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, contact_email, manager_sin, name) VALUES (" +
                hotel.getHotelNum() + ", " +
                hotel.getChainId() + ", " +
                hotel.getRating() + ", '" +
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

    /**
     * Method to get all the hotels belong to a specific chain
     *
     * @return List of hotels
     * @throws Exception when trying to connect to database
     */
    public List<Hotel> getHotelsByChain(int chainId) throws Exception {

        String sql = "SELECT hotel_num, chain_id, rating, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, contact_email, manager_sin, name " +
                "FROM hotel_management.hotel WHERE chain_id = " + chainId;

        ConnectionDB db = new ConnectionDB();

        List<Hotel> hotels = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Hotel hotel = new Hotel(
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id"),
                        rs.getInt("rating"),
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

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return hotels;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to update a hotel in the database
     *
     * @return List of hotels
     * @throws Exception when trying to connect to database
     */
    public String updateHotel(int hotelNum, int chainId, int rating,
                              String streetNumber, String streetName, String aptNumber,
                              String city, String province, String postalCode,
                              String contactEmail, String managerSin, String name) throws Exception {

        String sql = "UPDATE hotel_management.hotel SET " +
                "rating = " + rating + ", " +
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

            return "Hotel updated";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to delete a hotel from the database
     *
     * @return List of hotels
     * @throws Exception when trying to connect to database
     */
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
