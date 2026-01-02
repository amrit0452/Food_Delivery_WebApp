package com.tap.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
	
	private Map<Integer, CartItem> items;
	
	public Cart() {
		this.items = new HashMap<>();
	}
	
	public void addItem(CartItem item) {
		int itemId = item.getItemid();
		if(items.containsKey(itemId)) {
			CartItem existingItem = items.get(itemId);
			int newQua = item.getQuantity();
			
			int oldQua = existingItem.getQuantity();
			
			int sumqua = newQua + oldQua;
			
			existingItem.setQuantity(sumqua);
			
		} else {
			items.put(itemId,item);
		}
	}
	
	public void updateItem(int itemid, int quantity) {
		if(items.containsKey(itemid)) {
			if(quantity <= 0) {
				items.remove(itemid);
			} else {
				CartItem existingcartItem = items.get(itemid);
				existingcartItem.setQuantity(quantity);
			} 
		}
	}
	
	public void removeItem(int itemid) {
		items.remove(itemid);
	}
	
	public Map<Integer, CartItem> getItems(){
		return items;
	}
	
	public double getTotalPrice() {
		return items.values().stream().mapToDouble(item -> item.getPrice() * item.getQuantity()).sum();
	}
}
