package com.hms.service;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.hms.dao.UserDAO;
import com.hms.model.User;
import com.hms.utils.ApiResponse;

@Service
public class UserServiceImpl implements UserService {

	private static final Logger log = LogManager.getLogger(UserServiceImpl.class);

	@Autowired
	private UserDAO userDao;
	private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

	@Override
	public ApiResponse login(String userName, String password) {
		ApiResponse apiResponse = null;
		try {
			User user = userDao.findByUserName(userName);
			log.info("User : " + user);
			if (user != null && passwordEncoder.matches(password, user.getPassword())) {
				apiResponse = new ApiResponse("success", "Login successfully", user);
			} else {
				apiResponse = new ApiResponse("failed", "Login failed. Please enter valid password.");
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
				user.setPassword(passwordEncoder.encode(user.getPassword()));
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
	public ApiResponse findByUserId(int userId) {
		ApiResponse apiResponse = null;
		try {

			User user = userDao.findById(userId);
			if (user != null) {
				apiResponse = new ApiResponse("success", "User Found successfully", user);
			} else {
				apiResponse = new ApiResponse("failed", "User not Found");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "failed to found user" + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse findByUserName(String userName) {
		ApiResponse apiResponse = null;
		try {
			User user = userDao.findByUserName(userName);
			if (user != null) {
				apiResponse = new ApiResponse("success", "User Found successfully", user);
			} else {
				apiResponse = new ApiResponse("failed", "User not Found");
			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "failed to found user" + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse fingAllUser() {
		ApiResponse apiResponse = null;
		try {
			List<User> userList = userDao.findAllUser();
			apiResponse = new ApiResponse("success", "User list Found successfully", userList);

		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "failed to found user" + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse deleteById(int userId) {
		ApiResponse apiResponse = null;
		try {
			userDao.deleteById(userId);
			apiResponse = new ApiResponse("success", "User deleted successfully");

		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "failed to found user" + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;
	}

	@Override
	public ApiResponse updateUser(User user) {
		ApiResponse apiResponse = null;
		try {
			User user1 = userDao.findById(user.getUserId());
			if (user != null) {
				userDao.updateUser(user);
				apiResponse = new ApiResponse("success", "User updated successfully");

			}
		} catch (Exception e) {
			log.error("Exception : " + e.getMessage());

			apiResponse = new ApiResponse("failed", "failed to update user" + e.getMessage());
		}
		log.info("ApiResponse : " + apiResponse);
		return apiResponse;

	}

}
