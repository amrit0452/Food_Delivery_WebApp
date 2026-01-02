package com.tap.model;

public class Restaurant {
	
	private int restaurantId;
	private String name;
	private String cuisinetype;
	private String deliverytime;
	private String address;
	private String adminuserid;
	private String rating;
	private String isactive;
	private String imageURL;
	
	
	public Restaurant() {
		// TODO Auto-generated constructor stub
	}


	public Restaurant(int restaurantId, String name, String cuisinetype, String deliverytime, String address,
			String adminuserid, String rating, String isActive, String imageURL) {
		super();
		this.restaurantId = restaurantId;
		this.name = name;
		this.cuisinetype = cuisinetype;
		this.deliverytime = deliverytime;
		this.address = address;
		this.adminuserid = adminuserid;
		this.rating = rating;
		this.isactive = isActive;
		this.imageURL = imageURL;
	}


	public int getRestaurantId() {
		return restaurantId;
	}


	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getCuisinetype() {
		return cuisinetype;
	}


	public void setCuisinetype(String cuisinetype) {
		this.cuisinetype = cuisinetype;
	}


	public String getDeliverytime() {
		return deliverytime;
	}


	public void setDeliverytime(String deliverytime) {
		this.deliverytime = deliverytime;
	}


	public String getAddress() {
		return address;
	}


	public void setAddress(String address) {
		this.address = address;
	}


	public String getAdminuserid() {
		return adminuserid;
	}


	public void setAdminuserid(String adminuserid) {
		this.adminuserid = adminuserid;
	}


	public String getRating() {
		return rating;
	}


	public void setRating(String rating) {
		this.rating = rating;
	}


	public String getIsActive() {
		return isactive;
	}


	public void setIsActive(String isActive) {
		this.isactive = isActive;
	}


	public String getImageURL() {
		return imageURL;
	}


	public void setImageURL(String imageURL) {
		this.imageURL = imageURL;
	}


	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", name=" + name + ", cuisinetype=" + cuisinetype
				+ ", deliverytime=" + deliverytime + ", address=" + address + ", adminuserid=" + adminuserid
				+ ", rating=" + rating + ", isActive=" + isactive + ", imageURL=" + imageURL + "]";
	}
	
	


	
}
