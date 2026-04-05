package com.demo;

public class Hotel {

    private int hotelNum;
    private int chainId;
    private int rating;
    private int numRooms;
    private String addressStreetNumber;
    private String addressStreetName;
    private String addressStreetAptNumber;
    private String addressCity;
    private String addressProvince;
    private String addressPostalCode;
    private String contactEmail;
    private String managerSin;
    private String name;


    public Hotel(int hotelNum, int chainId, int rating, int numRooms,
                 String addressStreetNumber, String addressStreetName,
                 String addressStreetAptNumber, String addressCity,
                 String addressProvince, String addressPostalCode,
                 String contactEmail, String managerSin, String name) {

        this.hotelNum = hotelNum;
        this.chainId = chainId;
        this.rating = rating;
        this.numRooms = numRooms;
        this.addressStreetNumber = addressStreetNumber;
        this.addressStreetName = addressStreetName;
        this.addressStreetAptNumber = addressStreetAptNumber;
        this.addressCity = addressCity;
        this.addressProvince = addressProvince;
        this.addressPostalCode = addressPostalCode;
        this.contactEmail = contactEmail;
        this.managerSin = managerSin;
        this.name = name;
    }


    public int getHotelNum() {
        return hotelNum;
    }

    public int getChainId() {
        return chainId;
    }

    public int getRating() {
        return rating;
    }

    public int getNumRooms() {
        return numRooms;
    }

    public String getAddressStreetNumber() {
        return addressStreetNumber;
    }

    public String getAddressStreetName() {
        return addressStreetName;
    }

    public String getAddressStreetAptNumber() {
        return addressStreetAptNumber;
    }

    public String getAddressCity() {
        return addressCity;
    }

    public String getAddressProvince() {
        return addressProvince;
    }

    public String getAddressPostalCode() {
        return addressPostalCode;
    }

    public String getContactEmail() {
        return contactEmail;
    }

    public String getManagerSin() {
        return managerSin;
    }

    public String getName() {
        return name;
    }
}