package com.tap.dao;

import java.util.List;

import com.tap.model.Menu;


public interface MenuDAO {
	
	int addRestaurant(Menu menu);
	Menu getMenuById(int menuId);
	Menu getRestaurant(int restaurantID);
	void updateRestaurant(Menu restaurant);
	void deleteRestaurant(int menuId);
	List<Menu> getAllMenu(int restaurantId);
}
