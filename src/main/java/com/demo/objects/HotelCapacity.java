package com.demo.objects;

public class HotelCapacity {
    private Integer chain_id;
    private Integer hotel_num;
    private String name;
    private Integer total_capacity;

    public HotelCapacity(Integer chain_id, Integer hotel_num, String name, Integer total_capacity){
        this.chain_id = chain_id;
        this.hotel_num = hotel_num;
        this.name = name;
        this.total_capacity = total_capacity;
    }

    public Integer getChainId(){ return chain_id; }
    public Integer getHotelNum(){ return hotel_num;}
    public String getName(){ return name; }
    public Integer getTotalCapacity(){ return total_capacity;}

}
