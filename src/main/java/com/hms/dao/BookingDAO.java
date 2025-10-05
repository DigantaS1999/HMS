package com.hms.dao;

import com.hms.model.Booking;

public interface BookingDAO {

	void roomBook(Booking book);

	int cancelBookedRoom(int bookingId, int userId);

	Booking findByBookingIdAndUserId(int bookingId, int userId);

}
