package com.tap.model;

public class Menu1 {
	private int menuid;
	private int restaurantid;
	private String name;
	private String description;
	private String price;
	private String rating;
	private String imageURL;
	
	public Menu1() {
		// TODO Auto-generated constructor stub
	}

	public Menu1(int menuid, int restaurantid, String name, String description, String price, String rating,
			String imageURL) {
		super();
		this.menuid = menuid;
		this.restaurantid = restaurantid;
		this.name = name;
		this.description = description;
		this.price = price;
		this.rating = rating;
		this.imageURL = imageURL;
	}

	public int getMenuid() {
		return menuid;
	}

	public void setMenuid(int menuid) {
		this.menuid = menuid;
	}

	public int getRestaurantid() {
		return restaurantid;
	}

	public void setRestaurantid(int restaurantid) {
		this.restaurantid = restaurantid;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getPrice() {
		return price;
	}

	public void setPrice(String price) {
		this.price = price;
	}

	public String getRating() {
		return rating;
	}

	public void setRating(String rating) {
		this.rating = rating;
	}

	public String getImageURL() {
		return imageURL;
	}

	public void setImageURL(String imageURL) {
		this.imageURL = imageURL;
	}

	

	@Override
	public String toString() {
		return "Menu [" + "Restaurantid=" + restaurantid + ", name=" + name + ", description="
				+ description + ", price=" + price + ", rating=" + rating + ", imageURL=" + imageURL + ", isAvailable="
				+ "]";
	}
	
	
	

}
