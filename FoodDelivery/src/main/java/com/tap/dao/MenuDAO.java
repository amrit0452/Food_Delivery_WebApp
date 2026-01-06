package com.tap.dao;

import java.util.List;

import com.tap.model.Menu1;


public interface MenuDAO {
	
	int addRestaurant(Menu1 menu);
	Menu1 getMenuById(int menuId);
	Menu1 getRestaurant(int restaurantID);
	void updateRestaurant(Menu1 restaurant);
	void deleteRestaurant(int menuId);
	List<Menu1> getAllMenu(int restaurantId);
}
