package com.demo.objects;

public class Room {
    private int room_num;
    private int hotel_num;
    private int chain_id;
    private float price;
    private int capacity;
    private String view_type;
    private boolean is_extendable;


    public Room(int room_num, int hotel_num, int chain_id, float price, int capacity, String view_type, boolean is_extendable){
        this.room_num = room_num;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
        this.price = price;
        this.capacity = capacity;
        this.view_type = view_type;
        this.is_extendable = is_extendable;
    }

    public int getRoomNum() { return room_num; }
    public int getHotelNum() { return hotel_num; }
    public int getChainId() { return chain_id; }
    public float getPrice() { return price; }
    public int getCapacity() { return capacity; }
    public String getViewType() { return view_type; }
    public Boolean getIsExtendable() { return is_extendable; }
}