package com.demo.objects;

public class RentingBooking {

    private int booking_id;
    private int renting_id;

    public RentingBooking(int booking_id, int renting_id) {
        this.booking_id = booking_id;
        this.renting_id = renting_id;
    }

    public int getBookingId() { return this.booking_id; }
    public int getRentingId() { return this.renting_id; }

}