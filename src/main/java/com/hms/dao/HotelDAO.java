package com.hms.dao;

import java.util.List;

import com.hms.model.Hotel;

public interface HotelDAO {

	public void save(Hotel hotel);

	public Hotel findByHotelId(int hotelId);

	public Hotel findByHotelName(String hotelName);

	public List<Hotel> findHotelByCity(String hotelCity);

	public void updateHotel(Hotel hotel);

	public Hotel deleteHotel(int hotelId);

	public List<Hotel> findAllHotel();

}
