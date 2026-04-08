package com.demo.services;

import com.demo.ConnectionDB;
import com.demo.objects.Customer;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CustomerService {

    /**
     * Method to get all customers from the database
     *
     * @return List of customers from database
     * @throws Exception when trying to connect to database
     */
    public List<Customer> getCustomers() throws Exception {

        String sql = "SELECT customer_id, id_type, id_num, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, date_of_registration " +
                "FROM hotel_management.customer";
        ConnectionDB db = new ConnectionDB();

        List<Customer> customers = new ArrayList<>();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Customer customer = new Customer(
                        rs.getInt("customer_id"),
                        rs.getString("id_type"),
                        rs.getString("id_num"),
                        rs.getString("first_name"),
                        rs.getString("middle_name"),
                        rs.getString("last_name"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getDate("date_of_registration")
                );

                customers.add(customer);
            }

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return customers;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to get a customer by its id
     *
     * @return  Customer from database
     * @throws Exception when trying to connect to database
     */
    public Customer getCustomerById(int customerId) throws Exception {

        String sql = "SELECT customer_id, id_type, id_num, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, date_of_registration " +
                "FROM hotel_management.customer WHERE customer_id = " + customerId;
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Customer customer = new Customer(
                        rs.getInt("customer_id"),
                        rs.getString("id_type"),
                        rs.getString("id_num"),
                        rs.getString("first_name"),
                        rs.getString("middle_name"),
                        rs.getString("last_name"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getDate("date_of_registration")
                );
                rs.close();
                stmt.close();
                con.close();
                db.close();
                return customer;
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
     * Method to delete a customer from the database by its id
     *
     * @return  String with message
     * @throws Exception when trying to connect to database
     */
    public String deleteCustomerById(int customerId) throws Exception {

        String sql = "DELETE FROM hotel_management.customer WHERE customer_id = " + customerId;
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Customer deleted.";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to update a customer in the database
     *
     * @return  String success statement
     * @throws Exception when trying to connect to database
     */
    public String updateCustomer(String firstName, String middleName, String lastName, String idType, String idNum,
                                 String streetNumber, String streetName, String aptNumber,
                                 String city, String province, String postalCode, int customerId) throws Exception {

        String sql = "UPDATE hotel_management.customer SET " +
                "first_name = '" + firstName + "', " +
                "middle_name = '" + middleName + "', " +
                "last_name = '" + lastName + "', " +
                "id_type = '" + idType + "', " +
                "id_num = '" + idNum + "', " +
                "address_street_number = '" + streetNumber + "', " +
                "address_street_name = '" + streetName + "', " +
                "address_street_apt_number = '" + aptNumber + "', " +
                "address_city = '" + city + "', " +
                "address_province = '" + province + "', " +
                "address_postal_code = '" + postalCode + "' " +
                "WHERE customer_id = " + customerId;
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.executeUpdate();

            stmt.close();
            con.close();
            db.close();

            return "Customer updated.";
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }

    /**
     * Method to create a customer in the database
     *
     * @return  int the id of the customer that was created
     * @throws Exception when trying to connect to database
     */
    public int createCustomer(Customer customer) throws Exception {

        String sql = "INSERT INTO hotel_management.customer (id_type, id_num, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, date_of_registration) " +
                "VALUES ('" +
                customer.getIdType() + "', '" +
                customer.getIdNum() + "', '" +
                customer.getFirstName() + "', '" +
                customer.getMiddleName() + "', '" +
                customer.getLastName() + "', '" +
                customer.getAddressStreetNumber() + "', '" +
                customer.getAddressStreetName() + "', '" +
                customer.getAddressStreetAptNumber() + "', '" +
                customer.getAddressCity() + "', '" +
                customer.getAddressProvince() + "', '" +
                customer.getAddressPostalCode() + "', '" +
                customer.getDateOfRegistration() + "') RETURNING customer_id";
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            rs.next();
            int customerId = rs.getInt("customer_id");

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return customerId;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }
}