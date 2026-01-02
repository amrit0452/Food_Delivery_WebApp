package com.tap.dao;

import java.util.List;

import com.tap.model.UserRegistration;

public interface UserRegistrationDAO {
	
	int addUser(UserRegistration user);
	UserRegistration getUser(int userID);
	void updateUser(UserRegistration user);
	void deleteUser(int userId);
	List<UserRegistration> getAllUsers();

}
