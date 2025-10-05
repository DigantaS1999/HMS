package com.hms.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.hms.model.User;
import com.hms.service.UserService;

@RestController
@RequestMapping("/users")
public class UserController {
	@Autowired
	private UserService userService;

	

	@GetMapping("/byId/{userId}")
	User findUserByUserId(@PathVariable int userId) {
		return userService.findByUserId(userId);

	}

	@GetMapping("/byName/{userName}")
	User findByUserName(@PathVariable String userName) {
		return userService.findByUserName(userName);
	}

	@GetMapping
	List<User> findAllUser() {
		return userService.fingAllUser();
	}
	
	@DeleteMapping("/{userId}")
	void deleteUserById(@PathVariable int userId) {
		userService.deleteById(userId);
	}

}
