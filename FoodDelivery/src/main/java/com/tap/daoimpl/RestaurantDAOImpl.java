package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {
	//	private int restaurantId;
	//	private String name;
	//	private int adminId;
	//	private String address;
	//	private String description;
	//	private String rating;
	//	private String ETA;
	//	private String imageURL;
	private static final String INSERT_RESTAURANT = "INSERT INTO restaurant (name, adminid, address, description, rating, eta, imageURL, isAvailable)"
			+ "VALUES(?,?,?,?,?,?,?,?)";
	private static final String GET_ALL_RESTAURANT = "SELECT * FROM restaurant";

	@Override
	public int addRestaurant(Restaurant restaurant) {



		return 0;
	}

	@Override
	public Restaurant getRestaurant(int restaurantID) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void updateRestaurant(Restaurant restaurant) {
		// TODO Auto-generated method stub

	}

	@Override
	public void deleteRestaurant(int restaurantId) {
		// TODO Auto-generated method stub

	}

	@Override
	public List<Restaurant> getAllRestaurant() {
		List<Restaurant> listOfRestaurant = new ArrayList<Restaurant>();

		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_RESTAURANT);) {

			ResultSet res = pstmt.executeQuery();

			while(res.next()) {

				int restaurantid = res.getInt("restaurantid");
				String name = res.getString("name");
				String cuisinetype = res.getString("cuisinetype");
				String deliverytime = res.getString("deliverytime");
				String address = res.getString("address");
				String adminuserid = res.getString("adminuserid");
				String rating = res.getString("rating");
				String isActive = res.getString("isactive");
				String imageURL= res.getString("imageURL");
				Restaurant restaurant = new Restaurant(restaurantid, name, cuisinetype,deliverytime, address, adminuserid, rating, isActive, imageURL);
				listOfRestaurant.add(restaurant);
			}			
		} catch (SQLException e) {
			e.printStackTrace();

		}
		return listOfRestaurant;
	}

}
