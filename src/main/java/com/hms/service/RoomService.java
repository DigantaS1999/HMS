package com.hms.service;

import java.util.List;

import com.hms.model.Room;
import com.hms.utils.ApiResponse;

public interface RoomService {

	ApiResponse addRoom(Room room);

	ApiResponse findByRoomID(int roomId);

	ApiResponse findRoomList();

	ApiResponse updateRoom(Room room);

	ApiResponse deleteRoomById(int roomId);
	
	List<Room> findByHotelId(int hotelId);
}
