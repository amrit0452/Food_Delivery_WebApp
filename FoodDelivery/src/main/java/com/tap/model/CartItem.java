package com.tap.model;

public class CartItem {
	private int itemid;
	private String name;
	private int quantity;
	private double price;
	
	public CartItem() {
		// TODO Auto-generated constructor stub
	}

	public CartItem(int itemid, String name, int quantity, double price) {
		super();
		this.itemid = itemid;
		this.name = name;
		this.quantity = quantity;
		this.price = price;
	}

	public int getItemid() {
		return itemid;
	}

	public void setItemid(int itemid) {
		this.itemid = itemid;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	@Override
	public String toString() {
		return "CartItem [itemid=" + itemid + ", name=" + name + ", quantity=" + quantity + ", price=" + price + "]";
	}
	
	

}
