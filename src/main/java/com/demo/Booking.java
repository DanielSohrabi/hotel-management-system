package com.demo;

import java.sql.Date;

/**
 * Booking class to save booking information
 */
public class Booking {

    private int booking_id;
    private Date start_date;
    private Date end_date;
    private int customer_id;
    private int room_num;
    private int hotel_num;
    private int chain_id;

    public Booking(int booking_id, Date start_date, Date end_date, int customer_id, int room_num, int hotel_num, int chain_id) {
        this.booking_id = booking_id;
        this.start_date = start_date;
        this.end_date = end_date;
        this.customer_id = customer_id;
        this.room_num = room_num;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
    }

    /* Getters */
    public int getBookingId() { return this.booking_id; }
    public Date getStartDate() { return this.start_date; }
    public Date getEndDate() { return this.end_date; }
    public int getCustomerId() { return this.customer_id; }
    public int getRoomNum() { return this.room_num; }
    public int getHotelNum() { return this.hotel_num; }
    public int getChainId() { return this.chain_id; }

    /* Setters */
}