package com.hms.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.hms.model.Room;
import com.hms.service.HotelServiceImpl;
import com.hms.service.RoomService;
import com.hms.utils.ApiResponse;

@RestController
@RequestMapping("/room")
public class RoomController {

	private static final Logger log = LogManager.getLogger(RoomController.class);

	@Autowired
	private RoomService roomService;

	@PostMapping(consumes = "application/json", produces = "application/json")
	public ApiResponse addRoom(@RequestBody Room room) {
		log.info("inside addRoom");
		log.info("Room : " + room);
		return roomService.addRoom(room);
	}

	@GetMapping("/{roomId}")
	public ApiResponse searchRoomById(@PathVariable int roomId) {
		return roomService.findByRoomID(roomId);
	}

	@GetMapping
	public ApiResponse findRoomList() {
		return roomService.findRoomList();
	}

	@PutMapping
	public ApiResponse updateRoom(@RequestBody Room room) {

		return roomService.updateRoom(room);
	}

	@DeleteMapping("/{roomId}")
	public ApiResponse deleteRoomById(@PathVariable int roomId) {
		return roomService.deleteRoomById(roomId);
	}
}
