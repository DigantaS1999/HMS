package com.hms.dto;

import java.util.Set;

public class HotelDTO {
    private int hotelId;
    private String hotelName;
    private String hotelCity;
    private Set<RoomDTO> rooms;

    // Getters and Setters
    public int getHotelId() { return hotelId; }
    public void setHotelId(int hotelId) { this.hotelId = hotelId; }
    public String getHotelName() { return hotelName; }
    public void setHotelName(String hotelName) { this.hotelName = hotelName; }
    public String getHotelCity() { return hotelCity; }
    public void setHotelCity(String hotelCity) { this.hotelCity = hotelCity; }
    public Set<RoomDTO> getRooms() { return rooms; }
    public void setRooms(Set<RoomDTO> rooms) { this.rooms = rooms; }
}
