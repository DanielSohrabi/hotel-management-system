package com.demo;

/**
 * Grade class to save grade information
 */
public class Customer {

    private int customer_id;
    private String first_name;
    private String middle_name;
    private String last_name;

    public Customer(int customer_id, String first_name, String middle_name, String last_name) {
        this.customer_id = customer_id;
        if (middle_name != null){
            this.middle_name = middle_name;
        }
        else{
            this.middle_name = "";
        }
        this.last_name = last_name;
        this.first_name = first_name;
    }

    /* Getters */
    public int getCustomerId() { return this.customer_id; }
    public String getFirstName() { return this.first_name; }
    public String getFullName() { return this.first_name + " " + this.middle_name + " " + this.last_name; }

    /* Setters */
}
