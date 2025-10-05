package com.hms.dao;

import java.util.List;

import com.hms.model.User;

public interface UserDAO {
	void save(User user);

	User findById(int userId);

	User findByUserName(String userName);

	void deleteById(int userId);

	void updateUser(User user);
	
	List<User> findAllUser();
}
