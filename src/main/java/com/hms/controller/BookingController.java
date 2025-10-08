package com.hms.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.hms.model.Booking;
import com.hms.model.Room;
import com.hms.service.BookingService;
import com.hms.service.RoomService;
import com.hms.utils.ApiResponse;

@Controller
@RequestMapping("/booking")
public class BookingController {

	@Autowired
	private BookingService bookingService;
	@Autowired
	private RoomService roomService;

	@GetMapping("/roomBooking/{hotelId}")
	public String roomBooking(@PathVariable int hotelId, Model model) {
		
		List<Room> list = roomService.findByHotelId(hotelId);
		model.addAttribute("roomList",list);
		return "booking";
	}

	@PostMapping
	@ResponseBody
	public ApiResponse BookedRoom(@RequestBody Booking book) {
		return bookingService.roomBook(book);
	}

	@PutMapping("/{bookingId}/{userId}")
	@ResponseBody
	public ApiResponse cancelledBookedRoom(@PathVariable int bookingId, @PathVariable int userId) {
		System.out.println(bookingId + " " + userId);
		return bookingService.cancelBookedRoom(bookingId, userId);
	}

	@GetMapping("/{bookingId}/{userId}")
	@ResponseBody
	public ApiResponse findByBookingIdAndUserId(@PathVariable int bookingId, @PathVariable int userId) {
		return bookingService.findByBookingIdAndUserId(bookingId, userId);
	}
	
	@GetMapping
	@ResponseBody
	public ApiResponse findBookedRoomList() {
		return bookingService.findAllBookingList();
	}

	@GetMapping("/{userId}")
	@ResponseBody
	public ApiResponse findBookedRoomByUserId(@PathVariable int userId) {
		return bookingService.findAllBookingUserId(userId);
	}
}
