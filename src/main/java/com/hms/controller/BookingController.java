package com.hms.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.hms.model.Booking;
import com.hms.service.BookingService;
import com.hms.utils.ApiResponse;

@RestController
@RequestMapping("/booking")
public class BookingController {

	@Autowired
	private BookingService bookingService;

	@PostMapping
	public ApiResponse BookedRoom(@RequestBody Booking book) {
		return bookingService.roomBook(book);
	}

	@PutMapping("/{bookingId}/{userId}")
	public ApiResponse cancelledBookedRoom(@PathVariable int bookingId, @PathVariable int userId) {
		return bookingService.cancelBookedRoom(bookingId, userId);
	}

	@GetMapping("/{bookingId}/{userId}")
	public ApiResponse findByBookingIdAndUserId(@PathVariable int bookingId, @PathVariable int userId) {
		return bookingService.findByBookingIdAndUserId(bookingId, userId);
	}
}
