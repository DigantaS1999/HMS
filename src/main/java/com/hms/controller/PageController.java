package com.hms.controller;

import org.apache.logging.log4j.Logger;
import org.apache.logging.log4j.LogManager;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.hms.service.UserServiceImpl;

@Controller
public class PageController {

	private static final Logger log = LogManager.getLogger(PageController.class);

	@GetMapping({"/","/index"})
	public String index() {
		log.info("inside index page");
		return "index";
	}

	@GetMapping("/login")
	public String login() {
		log.info("inside login page");
		return "login";
	}

	@GetMapping("/adminDashboard")
	public String adminDashboard() {
		log.info("inside adminDashboard page");
		return "admin-dashboard";
	}

	@GetMapping("/customerDashboard")
	public String customerDashboard() {
		log.info("inside customerDashboard page");
		return "customer-dashboard";
	}

	@GetMapping("/register")
	public String register() {
		log.info("inside register page");
		return "register";
	}

	@GetMapping("/hotelPage")
	public String hotelView() {
		log.info("inside hotelView");
		return "hotel-page";
	}
	
	@GetMapping("/roomPage")
	public String roomPage() {
		log.info("inside roomPage");
		return "room-page";
	}
	
	@GetMapping("/hotelBooking")
	public String hotelBooking() {
		log.info("inside hotelBooking");
		return "hotel-booking";
	}
	
	@GetMapping("/bookingHistory")
	public String bookingHistory() {
		log.info("inside bookingHistory");
		return "booking-history";
	}
	
	
	@GetMapping("/customerBookingHistory")
	public String customerBookingHistory() {
		log.info("inside bookingHistory");
		return "customer-booking-history";
	}
	
}
