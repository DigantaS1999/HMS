package com.hms.service;

import com.hms.model.Booking;
import com.hms.utils.ApiResponse;

public interface BookingService {

	ApiResponse roomBook(Booking booking);

	ApiResponse cancelBookedRoom(int bookingId, int userId);

	ApiResponse findByBookingIdAndUserId(int bookingId, int userId);
}
