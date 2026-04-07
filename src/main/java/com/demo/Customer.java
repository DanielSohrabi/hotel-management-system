package com.demo;

import java.sql.Date;

/**
 * Customer class to save customer information
 */
public class Customer {

    private int customer_id;
    private String id_type;
    private String id_num;
    private String first_name;
    private String middle_name;
    private String last_name;
    private String address_street_number;
    private String address_street_name;
    private String address_street_apt_number;
    private String address_city;
    private String address_province;
    private String address_postal_code;
    private Date date_of_registration;

    public Customer(int customer_id, String id_type, String id_num, String first_name, String middle_name, String last_name,
                    String address_street_number, String address_street_name, String address_street_apt_number,
                    String address_city, String address_province, String address_postal_code, Date date_of_registration) {
        this.customer_id = customer_id;
        this.id_type = id_type;
        this.id_num = id_num;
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
        this.date_of_registration = date_of_registration;
    }

    /* Getters */
    public int getCustomerId() { return this.customer_id; }
    public String getIdType() { return this.id_type; }
    public String getIdNum() { return this.id_num; }
    public String getFirstName() { return this.first_name; }
    public String getMiddleName() { return this.middle_name; }
    public String getLastName() { return this.last_name; }
    public String getAddressStreetNumber() { return this.address_street_number; }
    public String getAddressStreetName() { return this.address_street_name; }
    public String getAddressStreetAptNumber() { return this.address_street_apt_number; }
    public String getAddressCity() { return this.address_city; }
    public String getAddressProvince() { return this.address_province; }
    public String getAddressPostalCode() { return this.address_postal_code; }
    public Date getDateOfRegistration() { return this.date_of_registration; }
    public String getFullName() { return this.first_name + " " + this.middle_name + " " + this.last_name; }

    /* Setters */
}