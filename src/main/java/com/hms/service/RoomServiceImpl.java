package com.hms.service;

import java.util.ArrayList;
import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.hms.dao.RoomDAO;
import com.hms.model.Room;
import com.hms.utils.ApiResponse;

@Service
public class RoomServiceImpl implements RoomService {

	private static final Logger log = LogManager.getLogger(RoomServiceImpl.class);

	@Autowired
	private RoomDAO roomDao;

	@Override
	public ApiResponse addRoom(Room room) {

		ApiResponse apiResponse = null;
		try {
			Room room1 = roomDao.findByRoomNumberAndType(room.getRoomNumber(), room.getRoomType(), room.getHotelId());
			log.info("Room : " + room);
			if (room1 != null) {
				apiResponse = new ApiResponse("failed", "Room already added");
			} else {
				roomDao.save(room);
				apiResponse = new ApiResponse("success", "Room added successfully", room);
			}
		} catch (Exception e) {

			log.error("Exception : " + e.getMessage());
			apiResponse = new ApiResponse("failed", "Failed to add new room." + e.getMessage());

		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByRoomID(int roomId) {
		ApiResponse apiResponse = null;
		try {
			Room room = roomDao.findByRoomId(roomId);
			log.info("Room : " + room);
			if (room != null) {
				apiResponse = new ApiResponse("success", "Room find successfully", room);
			} else {
				apiResponse = new ApiResponse("failed", "Room not found");
			}
		} catch (Exception e) {

			log.error("Exception : " + e.getMessage());
			apiResponse = new ApiResponse("failed", "Failed to add new room." + e.getMessage());

		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findRoomList() {
		ApiResponse apiResponse = null;
		try {
			List<Room> roomList = roomDao.findAllRoom();
			apiResponse = new ApiResponse("success", "room list fetch successfully", roomList);
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());
			apiResponse = new ApiResponse("failed", "Failed to fetch room list." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse updateRoom(Room room) {
		ApiResponse apiResponse = null;
		try {
			Room r1 = roomDao.findByRoomId(room.getRoomId());
			if (r1 != null) {
				roomDao.updateRoom(room);
				apiResponse = new ApiResponse("success", "room updated successfully", room);
			} else {
				apiResponse = new ApiResponse("failed", "room id not found", room);
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());
			apiResponse = new ApiResponse("failed", "Failed to update room." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	}

	@Override
	public ApiResponse deleteRoomById(int roomId) {
		ApiResponse apiResponse = null;
		try {
			Room room = roomDao.findByRoomId(roomId);
			if (room != null) {
				roomDao.deleteRoom(roomId);
				apiResponse = new ApiResponse("success", "room deleted successfully", room);
			} else {
				apiResponse = new ApiResponse("failed", "room not found");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());
			apiResponse = new ApiResponse("failed", "Failed to delete room." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	}

	@Override
	public List<Room> findByHotelId(int hotelId) {
		List<Room> roomList = new ArrayList<Room>();
		try {
			roomList = roomDao.findByHotelId(hotelId);

		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

		}
		log.info("RoomList : " + roomList);
		return roomList;
	}

}
