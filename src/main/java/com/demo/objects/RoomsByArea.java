package com.demo.objects;

public class RoomsByArea {

    private String area;
    private Integer total_available_rooms;


    public RoomsByArea(String area, Integer total_available_rooms){
        this.area = area;
        this.total_available_rooms = total_available_rooms;
    }

    public String getArea(){ return area;}
    public Integer getTotalAvailableRooms(){return total_available_rooms;}
}
