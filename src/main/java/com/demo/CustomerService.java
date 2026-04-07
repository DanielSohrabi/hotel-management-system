package com.demo;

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

        // sql query
        String sql = "SELECT customer_id, id_type, id_num, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, date_of_registration " +
                "FROM hotel_management.customer";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all customers retrieved from database
        List<Customer> customers = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // iterate through the result set
            while (rs.next()) {
                // create new customer object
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

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the customers retrieved from database
            return customers;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public Customer getCustomerById(int customerId) throws Exception {

        // sql query
        String sql = "SELECT customer_id, id_type, id_num, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, date_of_registration " +
                "FROM hotel_management.customer WHERE customer_id = " + customerId;
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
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
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public String deleteCustomerById(int customerId) throws Exception {

        // sql query
        String sql = "DELETE FROM hotel_management.customer WHERE customer_id = " + customerId;
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // execute the query
            stmt.executeUpdate();

            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return success message
            return "Customer successfully deleted!";
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public String updateCustomer(String firstName, String middleName, String lastName, String idType, String idNum,
                                 String streetNumber, String streetName, String aptNumber,
                                 String city, String province, String postalCode, int customerId) throws Exception {

        // sql query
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
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // execute the query
            stmt.executeUpdate();

            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return success message
            return "Customer successfully updated!";
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public int createCustomer(Customer customer) throws Exception {

        // sql query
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
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // get the generated customer_id
            rs.next();
            int customerId = rs.getInt("customer_id");

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the generated customer_id
            return customerId;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }
}