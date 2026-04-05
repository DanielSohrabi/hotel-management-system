package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class EmployeeService {

    /**
     * Method to get all employees from the database
     *
     * @return List of employees from database
     * @throws Exception when trying to connect to database
     */
    public List<Employee> getEmployees() throws Exception {

        // sql query
        String sql = "SELECT sin, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, " +
                "hotel_num, chain_id FROM hotel_management.employee";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // data structure to keep all employees retrieved from database
        List<Employee> employees = new ArrayList<>();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // iterate through the result set
            while (rs.next()) {
                // create new employee object
                Employee employee = new Employee(
                        rs.getString("sin"),
                        rs.getString("first_name"),
                        rs.getString("middle_name"),
                        rs.getString("last_name"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id")
                );

                employees.add(employee);
            }

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the employees retrieved from database
            return employees;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public Employee getEmployeeById(String sin) throws Exception {

        String sql = "SELECT sin, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, " +
                "hotel_num, chain_id FROM hotel_management.employee WHERE sin = '" + sin + "'";
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Employee employee = new Employee(
                        rs.getString("sin"),
                        rs.getString("first_name"),
                        rs.getString("middle_name"),
                        rs.getString("last_name"),
                        rs.getString("address_street_number"),
                        rs.getString("address_street_name"),
                        rs.getString("address_street_apt_number"),
                        rs.getString("address_city"),
                        rs.getString("address_province"),
                        rs.getString("address_postal_code"),
                        rs.getInt("hotel_num"),
                        rs.getInt("chain_id")
                );
                rs.close();
                stmt.close();
                con.close();
                db.close();
                return employee;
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
}