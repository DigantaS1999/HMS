package com.hms.controller;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.hms.model.User;
import com.hms.service.UserService;
import com.hms.utils.ApiResponse;
import com.hms.utils.JwtUtil;

@Controller
@RequestMapping("/auth")
public class AuthController {

	private static final Logger log = LogManager.getLogger(AuthController.class);

	@Autowired
	private UserService userService;

	@Autowired
	private AuthenticationManager authenticationManager;

	@PostMapping("/login")
	@ResponseBody
	public ApiResponse login(HttpServletResponse response, HttpSession session, @RequestParam String userName,
			@RequestParam String password) {
		log.info("Inside login");
		log.info(userName + " " + password);

		Authentication auth = authenticationManager
				.authenticate(new UsernamePasswordAuthenticationToken(userName, password));

		ApiResponse apiResponse = userService.login(userName, password);
		User user = (User) apiResponse.getData();
		log.info("User : " + user);

		String token = JwtUtil.generateToken(user.getUserId(), user.getEmailId(), user.getRole().name(),
				user.getUserName());

		// Create cookie to store JWT securely
		Cookie cookie = new Cookie("JWT-TOKEN", token);
		cookie.setHttpOnly(false); // Prevent JavaScript access (more secure)
		cookie.setPath("/"); // Cookie accessible across whole app
		cookie.setMaxAge(60 * 60); // Valid for 1 hour
		response.addCookie(cookie); // Add cookie to response

		session.setAttribute("userData", user);
		return apiResponse;
	}

	@PostMapping("/register")
	@ResponseBody
	public ApiResponse register(@RequestBody User user) {
		log.info("Inside login");
		log.info("user : " + user);
		return userService.register(user);
	}

	// ===================== Logout (GET) =====================
	@GetMapping("/logout")
	public String logout(HttpServletResponse response, HttpSession session) {

		response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		response.setHeader("Pragma", "no-cache");
		response.setDateHeader("Expires", 0);

		// Remove JWT cookie by setting null value & expiry = 0
		Cookie cookie = new Cookie("JWT-TOKEN", null);
		cookie.setHttpOnly(true);
		cookie.setPath("/");
		cookie.setMaxAge(0); // Deletes cookie immediately
		response.addCookie(cookie);

		// Redirect user to login page after logout
		return "redirect:/index";
	}
}
