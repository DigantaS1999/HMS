package com.hms.service;

import java.util.List;

import com.hms.model.User;
import com.hms.utils.ApiResponse;

public interface UserService {

	ApiResponse login(String userName, String password);

	ApiResponse register(User user);

	ApiResponse findByUserId(int userId);

	ApiResponse findByUserName(String userName);

	ApiResponse fingAllUser();

	ApiResponse deleteById(int userId);

	ApiResponse updateUser(User user);

}
