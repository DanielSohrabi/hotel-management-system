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

    public int createEmployee(Employee employee) throws Exception {

        // sql query
        String sql = "INSERT INTO hotel_management.employee (sin, first_name, middle_name, last_name, " +
                "address_street_number, address_street_name, address_street_apt_number, " +
                "address_city, address_province, address_postal_code, hotel_num, chain_id) " +
                "VALUES ('" +
                employee.getSin() + "', '" +
                employee.getFirstName() + "', '" +
                employee.getMiddleName() + "', '" +
                employee.getLastName() + "', '" +
                employee.getAddressStreetNumber() + "', '" +
                employee.getAddressStreetName() + "', '" +
                employee.getAddressStreetAptNumber() + "', '" +
                employee.getAddressCity() + "', '" +
                employee.getAddressProvince() + "', '" +
                employee.getAddressPostalCode() + "', " +
                employee.getHotelNum() + ", " +
                employee.getChainId() + ")";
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

            // return success
            return 1;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public String deleteEmployeeById(String sin) throws Exception {

        // sql query
        String sql = "DELETE FROM hotel_management.employee WHERE sin = '" + sin + "'";

        String sql_employee_role = "DELETE FROM hotel_management.employee_role WHERE sin = '" + sin + "'";
        String sql_employee_renting = "DELETE FROM hotel_management.employee_role WHERE sin = '" + sin + "'";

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
            return "Employee successfully deleted!";
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }

    public String updateEmployee(String sin, String firstName, String middleName, String lastName,
                                 String streetNumber, String streetName, String aptNumber,
                                 String city, String province, String postalCode,
                                 int hotelNum, int chainId) throws Exception {

        // sql query
        String sql = "UPDATE hotel_management.employee SET " +
                "first_name = '" + firstName + "', " +
                "middle_name = '" + middleName + "', " +
                "last_name = '" + lastName + "', " +
                "address_street_number = '" + streetNumber + "', " +
                "address_street_name = '" + streetName + "', " +
                "address_street_apt_number = '" + aptNumber + "', " +
                "address_city = '" + city + "', " +
                "address_province = '" + province + "', " +
                "address_postal_code = '" + postalCode + "', " +
                "hotel_num = " + hotelNum + ", " +
                "chain_id = " + chainId + " " +
                "WHERE sin = '" + sin + "'";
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
            return "Employee successfully updated!";
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }
}