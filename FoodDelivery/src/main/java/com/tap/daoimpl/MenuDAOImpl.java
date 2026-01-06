package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.MenuDAO;
import com.tap.model.Menu1;
import com.tap.model.Menu1;
import com.tap.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {
	private static final String GET_ALL_MENU = "SELECT * FROM menu where restaurantid = ?";


	@Override
	public int addRestaurant(Menu1 menu) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public Menu1 getRestaurant(int restaurantID) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void updateRestaurant(Menu1 restaurant) {
		// TODO Auto-generated method stub
		
	}

	@Override
	public void deleteRestaurant(int menuId) {
		// TODO Auto-generated method stub
		
	}
	

	@Override
	public List<Menu1> getAllMenu(int restaurantId) {
		List<Menu1> listOfMenu = new ArrayList<Menu1>();

		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_MENU);) {
			
			pstmt.setInt(1, restaurantId);
			
			ResultSet res = pstmt.executeQuery();
			

			while(res.next()) {
				int menuid = res.getInt("menuid");
				int restaurantid = res.getInt("restaurantid");
				String itemname = res.getString("itemname");
				String description = res.getString("description");
				String price = res.getString("price");
				String rating = res.getString("rating");
				String imageURL = res.getString("imageURL");
				
				
				Menu1 restaurant = new Menu1(menuid, restaurantid, itemname, description,price, rating, imageURL);
				listOfMenu.add(restaurant);
			}			
		} catch (SQLException e) {
			e.printStackTrace();

		}
		return listOfMenu;
	}

	@Override
	public Menu1 getMenuById(int menuId) {
		String sql = "SELECT * FROM Menu WHERE menuid = ?";
		Menu1 menu = null;
		try(Connection connection = DBConnection.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)){
			stmt.setInt(1, menuId);
			
			ResultSet res= stmt.executeQuery();
			
			while(res.next()) {
				int menuid = res.getInt("menuid");
				int restaurantid = res.getInt("restaurantid");
				String itemname = res.getString("itemname");
				String description = res.getString("description");
				String price = res.getString("price");
				String rating = res.getString("rating");
				String imageURL = res.getString("imageURL");
				
				
				menu = new Menu1(menuid,restaurantid, itemname, description,price, rating, imageURL);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return menu;
	}

}
