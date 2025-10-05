package com.hms.service;

import java.util.List;

import com.hms.model.Hotel;
import com.hms.utils.ApiResponse;

public interface HotelService {

	ApiResponse addHotel(Hotel hotel);

	ApiResponse findByHotelId(int hotelId);

	ApiResponse findByHotelName(String hotelName);

	ApiResponse findByHotelCity(String city);

	ApiResponse updateHotel(Hotel hotel);

	ApiResponse deleteByHotelId(int hotelId);

	ApiResponse findByHotelList();
}
