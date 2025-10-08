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

import com.hms.model.Hotel;
import com.hms.service.HotelService;
import com.hms.utils.ApiResponse;

@RestController
@RequestMapping("/hotel")
public class HotelController {

	private static final Logger log = LogManager.getLogger(HotelController.class);

	@Autowired
	private HotelService hotelService;

	@PostMapping
	public ApiResponse registerHotel(@RequestBody Hotel hotel) {
		log.info("inside registerHotel");
		log.info("Hotel : " + hotel);
		return hotelService.addHotel(hotel);

	}

	@GetMapping("/findById/{hotelId}")
	public ApiResponse searchHotelById(@PathVariable int hotelId) {
		log.info("inside searchHotelById");
		return hotelService.findByHotelId(hotelId);
	}

	@GetMapping("/findByCity/{hotelCity}")
	public ApiResponse searchHotelByCity(@PathVariable String hotelCity) {
		log.info("inside searchHotelByCity");
		return hotelService.findByHotelCity(hotelCity);
	}

	@GetMapping("/findByName/{hotelName}")
	public ApiResponse searchHotelByName(@PathVariable String hotelName) {
		log.info("inside searchHotelByName");
		return hotelService.findByHotelName(hotelName);
	}

	@DeleteMapping("/{hotelId}")
	public ApiResponse deleteHotelById(@PathVariable int hotelId) {
		log.info("inside deleteHotelById");
		return hotelService.deleteByHotelId(hotelId);
	}

	@PutMapping
	public ApiResponse updateHotel(@RequestBody Hotel hotel) {
		log.info("inside updateHotel");
		return hotelService.updateHotel(hotel);
	}

	@GetMapping
	public ApiResponse findHotelList() {
		log.info("inside findHotelList");
		return hotelService.findByHotelList();
	}

}
