package com.hms.service;

import java.util.List;

import com.hms.model.User;
import com.hms.utils.ApiResponse;

public interface UserService {

	ApiResponse login(String userName, String password);
	
	ApiResponse register(User user);

	User findByUserId(int userId);

	User findByUserName(String userName);

	List<User> fingAllUser();

	void deleteById(int userId);

	void updateUser(User user);

}
