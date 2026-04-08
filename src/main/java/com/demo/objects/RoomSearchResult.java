package com.demo.objects;

public class RoomSearchResult {

    private String chain_id;
    private String hotel_num;
    private String hotel_chain_name;
    private String hotel_name;
    private int rating;
    private String address_street_number;
    private String address_street_name;
    private String address_city;
    private String address_province;
    private String address_postal_code;
    private int room_num;
    private int capacity;
    private double price;

    public RoomSearchResult(String chain_id, String hotel_num, String hotel_chain_name, String hotel_name, int rating,
                            String address_street_number, String address_street_name,
                            String address_city, String address_province,
                            String address_postal_code, int room_num,
                            int capacity, double price) {

        this.chain_id = chain_id;
        this.hotel_num = hotel_num;
        this.hotel_chain_name = hotel_chain_name;
        this.hotel_name = hotel_name;
        this.rating = rating;
        this.address_street_number = address_street_number;
        this.address_street_name = address_street_name;
        this.address_city = address_city;
        this.address_province = address_province;
        this.address_postal_code = address_postal_code;
        this.room_num = room_num;
        this.capacity = capacity;
        this.price = price;
    }

    public String getChainId() {
        return chain_id;
    }

    public String getHotelNum() {
        return hotel_num;
    }

    public String getHotelChainName() {
        return hotel_chain_name;
    }

    public String getHotelName() {
        return hotel_name;
    }

    public int getRating() {
        return rating;
    }

    public String getAddress() {
        return address_street_number + " " + address_street_name + ", " +
                address_city + ", " + address_province + " " + address_postal_code;
    }

    public int getRoomNum() {
        return room_num;
    }

    public int getCapacity() {
        return capacity;
    }

    public double getPrice() {
        return price;
    }

}