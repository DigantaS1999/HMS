package com.hms.dto;

public class RoomDTO {
    private int roomId;
    private int roomNumber;
    private String roomType;
    private double price;
    private int capacity;
    private HotelSummaryDTO hotel; // Minimal hotel info

    // Getters and Setters
    public int getRoomId() { return roomId; }
    public void setRoomId(int roomId) { this.roomId = roomId; }
    public int getRoomNumber() { return roomNumber; }
    public void setRoomNumber(int roomNumber) { this.roomNumber = roomNumber; }
    public String getRoomType() { return roomType; }
    public void setRoomType(String roomType) { this.roomType = roomType; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public int getCapacity() { return capacity; }
    public void setCapacity(int capacity) { this.capacity = capacity; }
    public HotelSummaryDTO getHotel() { return hotel; }
    public void setHotel(HotelSummaryDTO hotel) { this.hotel = hotel; }
}
