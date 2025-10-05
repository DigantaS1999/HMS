package com.hms.service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.hms.dao.HotelDAO;
import com.hms.model.Hotel;
import com.hms.utils.ApiResponse;

@Service
public class HotelServiceImpl implements HotelService {

	private static final Logger log = LogManager.getLogger(HotelServiceImpl.class);
	@Autowired
	private HotelDAO hotelDao;

	@Override
	public ApiResponse addHotel(Hotel hotel) {
		ApiResponse apiResponse = null;
		try {
			Hotel hotel1 = hotelDao.findByHotelName(hotel.getHotelName());
			log.info("hotel1 : " + hotel1);
			if (hotel1 != null) {
				apiResponse = new ApiResponse("failed",
						"Hotel with name '" + hotel.getHotelName() + "' already exists.");
			} else {
				hotelDao.save(hotel);
				apiResponse = new ApiResponse("success", "Hotel save successfully.", hotel);
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to add new hotel." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByHotelId(int hotelId) {
		ApiResponse apiResponse = null;
		try {
			Hotel hotel = hotelDao.findByHotelId(hotelId);
			if (hotel != null) {
				apiResponse = new ApiResponse("success", "Hotel find successfully", hotel);

			} else {
				apiResponse = new ApiResponse("failed", "Hotel not found.");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to add new hotel." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByHotelName(String hotelName) {
		ApiResponse apiResponse = null;
		try {
			Hotel hotel = hotelDao.findByHotelName(hotelName);
			if (hotel != null) {
				apiResponse = new ApiResponse("success", "Hotel find successfully", hotel);

			} else {
				apiResponse = new ApiResponse("failed", "Hotel not found.");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to add new hotel." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByHotelCity(String city) {
		ApiResponse apiResponse = null;
		try {
			List<Hotel> hotel = hotelDao.findHotelByCity(city);
			if (hotel != null) {
				apiResponse = new ApiResponse("success", "Hotel find successfully", hotel);

			} else {
				apiResponse = new ApiResponse("failed", "Hotel not found.");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to fetch hotel." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;

	}

	@Override
	public ApiResponse updateHotel(Hotel hotel) {
		ApiResponse apiResponse = null;
		try {
			Hotel hotel1 = hotelDao.findByHotelId(hotel.getHotelId());
			if (hotel1 != null) {
				hotelDao.updateHotel(hotel);
				apiResponse = new ApiResponse("success", "Hotel data updated successfully", hotel);

			} else {
				apiResponse = new ApiResponse("failed", "Hotel not found.");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to update hotel data." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse deleteByHotelId(int hotelId) {
		ApiResponse apiResponse = null;
		try {
			Hotel hotel = hotelDao.findByHotelId(hotelId);
			if (hotel != null) {
				hotelDao.deleteHotel(hotelId);
				apiResponse = new ApiResponse("success", "Hotel deleted successfully", hotel);

			} else {
				apiResponse = new ApiResponse("failed", "Hotel not found.");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to delete hotel." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByHotelList() {
		ApiResponse apiResponse = null;
		try {
			List<Hotel> hotelList = hotelDao.findAllHotel();
			apiResponse = new ApiResponse("success", "Hotel List fetch successfully.", hotelList);
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Failed to fetch hotel list." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

}
