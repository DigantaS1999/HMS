package com.hms.controller;

import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.hms.model.User;
import com.hms.service.UserService;
import com.hms.utils.ApiResponse;

@RestController
@RequestMapping("/auth")
public class AuthController {

	private static final Logger log = LogManager.getLogger(AuthController.class);
	@Autowired
	private UserService userService;

	@PostMapping("/login")
	public ApiResponse login(HttpSession session, @RequestParam String userName, @RequestParam String password) {
		log.info("Inside login");
		log.info(userName + " " + password);
		ApiResponse response = userService.login(userName, password);
		session.setAttribute("userData", response.getData());
		return response;
	}

	@PostMapping("/register")
	public ApiResponse register(@RequestBody User user) {
		log.info("Inside login");
		log.info("user : " + user);
		return userService.register(user);
	}

}
