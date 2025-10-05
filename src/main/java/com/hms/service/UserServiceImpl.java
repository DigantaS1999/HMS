package com.hms.service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.hms.dao.UserDAO;
import com.hms.model.User;
import com.hms.utils.ApiResponse;

@Service
public class UserServiceImpl implements UserService {

	private static final Logger log = LogManager.getLogger(UserServiceImpl.class);

	@Autowired
	private UserDAO userDao;

	@Override
	public ApiResponse login(String userName, String password) {
		ApiResponse apiResponse = null;
		try {
			User user = userDao.findByUserName(userName);
			log.info("User : " + user);
			if (user != null) {
				if (user.getPassword().equals(password)) {
					apiResponse = new ApiResponse("success", "Login successfully", user);
				} else {
					apiResponse = new ApiResponse("failed", "Login failed. Please enter valid password.");
				}
			} else {
				apiResponse = new ApiResponse("failed", "Login failed. Please enter valid username and password.");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Login failed." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	public ApiResponse register(User user) {
		ApiResponse apiResponse = null;
		try {
			User user1 = userDao.findByUserName(user.getUserName());
			if (user1 != null) {
				apiResponse = new ApiResponse("Failed", "Username already exist.");
			} else {
				userDao.save(user);
				apiResponse = new ApiResponse("success", "User Register successfully");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "Login failed." + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public User findByUserId(int userId) {

		return userDao.findById(userId);
	}

	@Override
	public User findByUserName(String userName) {

		return userDao.findByUserName(userName);
	}

	@Override
	public List<User> fingAllUser() {

		return userDao.findAllUser();
	}

	@Override
	public void deleteById(int userId) {

		userDao.deleteById(userId);
	}

	@Override
	public void updateUser(User user) {
		userDao.updateUser(user);

	}

}
