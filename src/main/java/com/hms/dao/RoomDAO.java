package com.hms.dao;

import java.util.List;

import com.hms.model.Hotel;
import com.hms.model.Room;

public interface RoomDAO {

	void save(Room room);

	Room findByRoomId(int roomId);
	
	List<Room> findByHotelId(int hotelId);

	Room findByRoomNumberAndType(int roomNumber, String roomType, int hotelId);

	void updateRoom(Room room);

	Room deleteRoom(int roomId);

	List<Room> findAllRoom();
}
