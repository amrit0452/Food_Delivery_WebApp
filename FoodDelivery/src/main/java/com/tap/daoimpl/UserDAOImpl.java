package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.UserDAO;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDAOImpl implements UserDAO {

	private static final String INSERT_USER = "INSERT INTO user (userid, username, password, email, address, "
											+ "phonenumber,role, lastlogindate, createddate) VALUES(?,?,?,?,?,?,?,?,?)";
	private static final String GET_USER_BY_ID = "SELECT * FROM user WHERE userid = ?";
	
	private static final String UPDATE_USER = "UPDATE user SET username = ?, password = ?, email = ?, address = ?, phonenumber = ?"
			+ "WHERE userid = ?";
	private static final String GET_ALL_USER = "SELECT * FROM user";

	@Override
	public int addUser(User user) {
		
		int res = 0;
		
		try(Connection connection = DBConnection.getConnection();  // with this try with resources try(){} no need to close resources in finally
				PreparedStatement pstmt = connection.prepareStatement(INSERT_USER);) { // finally automatically given
			
			pstmt.setInt(1, user.getUserId());
			pstmt.setString(2, user.getUsername());
			pstmt.setString(3, user.getPassword());
			pstmt.setString(4, user.getEmail());
			pstmt.setString(5, user.getAddress());
			pstmt.setString(6, user.getPhoneNumber());
			pstmt.setString(7, user.getRole());
			pstmt.setTimestamp(8, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(9, new Timestamp(System.currentTimeMillis()));
			
			res = pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return res;
	}

	@Override
	public User getUser(int userID) {
		
		User user = null;
		 
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_USER_BY_ID);) {
			
			pstmt.setInt(1, userID);
			
			ResultSet res =  pstmt.executeQuery();
			
			
			while(res.next()) {
				
				int userid = res.getInt("userid");
				String username = res.getString("username");
				String password = res.getString("password");
				String email = res.getString("email");
				String address = res.getString("address");
				String phonenumber = res.getString("phonenumber");
				String role = res.getString("role");
				Timestamp createddate = res.getTimestamp("createddate");
				Timestamp lastlogindate = res.getTimestamp("lastlogindate");
				user = new User(userid, username, password, email, address, phonenumber, role, lastlogindate, createddate);
			}			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}
	
	
	
	@Override
	public void updateUser(User user) {
		
		try {
			
			Connection connection = DBConnection.getConnection();
			PreparedStatement pstmt = connection.prepareStatement(UPDATE_USER);
			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getPhoneNumber());
			pstmt.setInt(6, user.getUserId());
			
			int res = pstmt.executeUpdate();
			
			System.out.println(res +" rows updated successfully !! ");
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	
	
	@Override
	public void deleteUser(int userId) {
		// TODO Auto-generated method stub
		
	}

	
	
	
	@Override
	public List<User> getAllUsers() {
		
		List<User> listOfUsers = new ArrayList<User>();
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_USER);) {
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				
				int userid = res.getInt("userid");
				String username = res.getString("username");
				String password = res.getString("password");
				String email = res.getString("email");
				String address = res.getString("address");
				String phonenumber = res.getString("phonenumber");
				String role = res.getString("role");
				Timestamp createddate = res.getTimestamp("createddate");
				Timestamp lastlogindate = res.getTimestamp("lastlogindate");
				User user = new User(userid, username, password, email, address, phonenumber, role, lastlogindate, createddate);
				listOfUsers.add(user);
			}			
		} catch (SQLException e) {
			e.printStackTrace();
			
		}
		return listOfUsers;
	}

}
