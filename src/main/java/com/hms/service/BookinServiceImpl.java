package com.hms.service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.hms.dao.BookingDAO;
import com.hms.model.Booking;
import com.hms.utils.ApiResponse;

@Service
public class BookinServiceImpl implements BookingService {

	private static final Logger log = LogManager.getLogger(BookinServiceImpl.class);
	@Autowired
	private BookingDAO bookingDao;

	@Override
	public ApiResponse roomBook(Booking booking) {
		ApiResponse apiResponse = null;
		try {
			bookingDao.roomBook(booking);
			apiResponse = new ApiResponse("success", "Room booked successfully", booking);
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to booked room." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse cancelBookedRoom(int bookingId, int userId) {
		ApiResponse apiResponse = null;
		try {
			Booking booking = bookingDao.findByBookingIdAndUserId(bookingId, userId);
			if (booking != null) {
				int res = bookingDao.cancelBookedRoom(bookingId, userId);
				if (res > 0) {

					apiResponse = new ApiResponse("success", "Booked room Cancelled successfully", booking);
				} else {
					apiResponse = new ApiResponse("failed", "Failed to cancelled booked room ");
				}

			} else {
				apiResponse = new ApiResponse("failed", "Booked room not found ");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to cancelled room." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	}

	@Override
	public ApiResponse findByBookingIdAndUserId(int bookingId, int userId) {

		ApiResponse apiResponse = null;
		try {
			Booking booking = bookingDao.findByBookingIdAndUserId(bookingId, userId);
			if (booking != null) {
				apiResponse = new ApiResponse("success", "Booked room found successfully", booking);
			} else {
				apiResponse = new ApiResponse("failed", "Booked room not found ");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to found booked room." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	}

	@Override
	public ApiResponse findAllBookingList() {
		ApiResponse apiResponse = null;
		try {
			 List<Booking> bookingList =  bookingDao.findAllBookingList();
			apiResponse = new ApiResponse("success", "Booked room List fetch successfully", bookingList);
			
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to fetch booked room list." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	}

	@Override
	public ApiResponse findAllBookingUserId(int userId) {
		ApiResponse apiResponse = null;
		try {
			 List<Booking> bookingList =  bookingDao.findAllBookingUserId(userId);
			apiResponse = new ApiResponse("success", "Booked room List fetch successfully", bookingList);
			
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to fetch booked room list." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);

		return apiResponse;
	
	}

}
