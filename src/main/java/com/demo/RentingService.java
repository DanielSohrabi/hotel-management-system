package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class RentingService {

    /**
     * Method to create a new renting in the database
     *
     * @param renting renting object to be inserted into database
     * @return generated renting_id from database
     * @throws Exception when trying to connect to database
     */
    public int createRenting(Renting renting) throws Exception {

        // sql query
        String sql = "INSERT INTO hotel_management.renting (has_paid, checkin_date, checkout_date, employee_sin, customer_id, room_num, hotel_num, chain_id) " +
                "VALUES (" +
                renting.getHasPaid() + ", '" +
                renting.getCheckinDate() + "', '" +
                renting.getCheckoutDate() + "', '" +
                renting.getEmployeeSin() + "', " +
                renting.getCustomerId() + ", " +
                renting.getRoomNum() + ", " +
                renting.getHotelNum() + ", " +
                renting.getChainId() + ") RETURNING renting_id";
        // database connection object
        ConnectionDB db = new ConnectionDB();

        // try connect to database, catch any exceptions
        try (Connection con = db.getConnection()) {
            // prepare the statement
            PreparedStatement stmt = con.prepareStatement(sql);

            // get the results from executing the query
            ResultSet rs = stmt.executeQuery();

            // get the generated renting_id
            rs.next();
            int rentingId = rs.getInt("renting_id");

            // close the result set
            rs.close();
            // close the statement
            stmt.close();
            con.close();
            db.close();

            // return the generated renting_id
            return rentingId;
        } catch (Exception e) {
            // throw any errors occurred
            throw new Exception(e.getMessage());
        }
    }
}