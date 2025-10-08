package com.hms.dao;

import java.util.List;

import com.hms.model.Booking;

public interface BookingDAO {

	void roomBook(Booking book);

	int cancelBookedRoom(int bookingId, int userId);

	Booking findByBookingIdAndUserId(int bookingId, int userId);

	List<Booking> findAllBookingList();

	List<Booking> findAllBookingUserId(int userId);

}
