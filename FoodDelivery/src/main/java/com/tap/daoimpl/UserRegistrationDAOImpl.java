package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;

import com.tap.dao.UserRegistrationDAO;
import com.tap.model.UserRegistration;
import com.tap.util.DBConnection;

public class UserRegistrationDAOImpl implements UserRegistrationDAO {
	private static final String INSERT_USER = "INSERT INTO registeruser (username, email, phone, password, "
			+ "lastlogindate, createddate) VALUES(?,?,?,?,?,?)";
	
	private static final String GET_USER_BY_ID = "SELECT * FROM registeruser WHERE userid = ?";

	private static final String UPDATE_USER = "UPDATE registeruser SET username = ?, password = ?, email = ?, address = ?, phonenumber = ?"
			+ "WHERE userid = ?";
	private static final String GET_ALL_USER = "SELECT * FROM registeruser";

	@Override
	public int addUser(UserRegistration user) {
		int res = 0;

		try(Connection connection = DBConnection.getConnection();  // with this try with resources try(){} no need to close resources in finally
				PreparedStatement pstmt = connection.prepareStatement(INSERT_USER);) { // finally automatically given

			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, user.getEmail());
			pstmt.setString(3, user.getPhone());
			pstmt.setString(4, user.getPassword());
			pstmt.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));

			res = pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return res;
	}

	@Override
	public UserRegistration getUser(int userID) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void updateUser(UserRegistration user) {
		// TODO Auto-generated method stub

	}

	@Override
	public void deleteUser(int userId) {
		// TODO Auto-generated method stub

	}

	@Override
	public List<UserRegistration> getAllUsers() {
		// TODO Auto-generated method stub
		return null;
	}

}
