package com.demo.services;

import com.demo.ConnectionDB;
import com.demo.objects.Renting;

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
        ConnectionDB db = new ConnectionDB();

        try (Connection con = db.getConnection()) {
            PreparedStatement stmt = con.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            rs.next();
            int rentingId = rs.getInt("renting_id");

            rs.close();
            stmt.close();
            con.close();
            db.close();

            return rentingId;
        } catch (Exception e) {
            throw new Exception(e.getMessage());
        }
    }
}