package com.demo;

/**
 * Employee class to save employee information
 */
public class Employee {

    private String sin;
    private String first_name;
    private String middle_name;
    private String last_name;
    private String address_street_number;
    private String address_street_name;
    private String address_street_apt_number;
    private String address_city;
    private String address_province;
    private String address_postal_code;
    private int hotel_num;
    private int chain_id;

    public Employee(String sin, String first_name, String middle_name, String last_name,
                    String address_street_number, String address_street_name, String address_street_apt_number,
                    String address_city, String address_province, String address_postal_code,
                    int hotel_num, int chain_id) {
        this.sin = sin;
        this.first_name = first_name;
        if (middle_name != null) {
            this.middle_name = middle_name;
        } else {
            this.middle_name = "";
        }
        this.last_name = last_name;
        if (address_street_apt_number != null) {
            this.address_street_apt_number = address_street_apt_number;
        } else {
            this.address_street_apt_number = "";
        }
        this.address_street_number = address_street_number;
        this.address_street_name = address_street_name;
        this.address_city = address_city;
        this.address_province = address_province;
        this.address_postal_code = address_postal_code;
        this.hotel_num = hotel_num;
        this.chain_id = chain_id;
    }

    /* Getters */
    public String getSin() { return this.sin; }
    public String getFirstName() { return this.first_name; }
    public String getMiddleName() { return this.middle_name; }
    public String getLastName() { return this.last_name; }
    public String getFullName() { return this.first_name + " " + this.middle_name + " " + this.last_name; }
    public String getAddressStreetNumber() { return this.address_street_number; }
    public String getAddressStreetName() { return this.address_street_name; }
    public String getAddressStreetAptNumber() { return this.address_street_apt_number; }
    public String getAddressCity() { return this.address_city; }
    public String getAddressProvince() { return this.address_province; }
    public String getAddressPostalCode() { return this.address_postal_code; }
    public int getHotelNum() { return this.hotel_num; }
    public int getChainId() { return this.chain_id; }

    /* Setters */
}