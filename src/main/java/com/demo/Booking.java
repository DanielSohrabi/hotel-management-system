package com.demo;

import java.sql.Date;

/**
 * Booking class to save booking information
 */
public class Booking {

    private Integer booking_id;
    private Date start_date;
    private Date end_date;
    private Integer customer_id;
    private Integer room_num;
    private Integer hotel_num;
    private Integer chain_id;

    public Booking(Integer booking_id, Date start_date, Date end_date, Integer customer_id, Integer room_num, Integer hotel_num, Integer chain_id) {
        this.booking_id = booking_id;
        this.start_date = start_date;
        this.end_date = end_date;
        this.customer_id = customer_id;
        this.room_num = room_num;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
    }

    /* Getters */
    public Integer getBookingId() { return this.booking_id; }
    public Date getStartDate() { return this.start_date; }
    public Date getEndDate() { return this.end_date; }
    public Integer getCustomerId() { return this.customer_id; }
    public Integer getRoomNum() { return this.room_num; }
    public Integer getHotelNum() { return this.hotel_num; }
    public Integer getChainId() { return this.chain_id; }

}