package com.demo.objects;

public class HotelChain {

    private int chain_id;
    private String office_street_number;
    private String office_street_name;
    private String office_city;
    private String office_province;
    private String office_postal_code;
    private int num_hotels;
    private String name;


    public HotelChain(int chain_id, String office_street_number, String office_street_name,
                      String office_city, String office_province, String office_postal_code,
                      int num_hotels, String name) {

        this.chain_id = chain_id;
        this.office_street_number = office_street_number;
        this.office_street_name = office_street_name;
        this.office_city = office_city;
        this.office_province = office_province;
        this.office_postal_code = office_postal_code;
        this.num_hotels = num_hotels;
        this.name = name;
    }

    public int getChainId() {
        return chain_id;
    }
    public String getOfficeStreetNumber() {
        return office_street_number;
    }
    public String getOfficeStreetName() {
        return office_street_name;
    }
    public String getOfficeCity() {
        return office_city;
    }
    public String getOfficeProvince() {
        return office_province;
    }
    public String getOfficePostalCode() {
        return office_postal_code;
    }
    public int getNumHotels() {
        return num_hotels;
    }
    public String getName() {
        return name;
    }
}