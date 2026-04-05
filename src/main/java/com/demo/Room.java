package com.demo;

import java.math.BigDecimal;

/**
 * Room class to save room information
 */
public class Room {

    private int room_num;
    private int hotel_num;
    private int chain_id;
    private BigDecimal price;
    private int capacity;
    private String view_type;
    private boolean is_extendable;

    public Room(int room_num, int hotel_num, int chain_id, BigDecimal price, int capacity, String view_type, boolean is_extendable) {
        this.room_num = room_num;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
        this.price = price;
        this.capacity = capacity;
        this.view_type = view_type;
        this.is_extendable = is_extendable;
    }

    /* Getters */
    public int getRoomNum() { return this.room_num; }
    public int getHotelNum() { return this.hotel_num; }
    public int getChainId() { return this.chain_id; }
    public BigDecimal getPrice() { return this.price; }
    public int getCapacity() { return this.capacity; }
    public String getViewType() { return this.view_type; }
    public boolean getIsExtendable() { return this.is_extendable; }

    /* Setters */
}