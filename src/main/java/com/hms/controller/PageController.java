package com.hms.controller;

import org.apache.logging.log4j.Logger;
import org.apache.logging.log4j.LogManager;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import com.hms.service.UserServiceImpl;

@Controller
public class PageController {

	private static final Logger log = LogManager.getLogger(PageController.class);

	@GetMapping("/")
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
}
