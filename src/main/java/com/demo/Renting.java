package com.demo;

import java.sql.Date;

/**
 * Renting class to save renting information
 */
public class Renting {

    private int renting_id;
    private boolean has_paid;
    private Date checkin_date;
    private Date checkout_date;
    private String employee_sin;
    private int customer_id;
    private int room_num;
    private int hotel_num;
    private int chain_id;

    public Renting(boolean has_paid, Date checkin_date, Date checkout_date,
                   String employee_sin, int customer_id, int room_num, int hotel_num, int chain_id) {
        this.has_paid = has_paid;
        this.checkin_date = checkin_date;
        this.checkout_date = checkout_date;
        this.employee_sin = employee_sin;
        this.customer_id = customer_id;
        this.room_num = room_num;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
    }

    /* Getters */
    public int getRentingId() { return this.renting_id; }
    public boolean getHasPaid() { return this.has_paid; }
    public Date getCheckinDate() { return this.checkin_date; }
    public Date getCheckoutDate() { return this.checkout_date; }
    public String getEmployeeSin() { return this.employee_sin; }
    public int getCustomerId() { return this.customer_id; }
    public int getRoomNum() { return this.room_num; }
    public int getHotelNum() { return this.hotel_num; }
    public int getChainId() { return this.chain_id; }

    /* Setters */
}