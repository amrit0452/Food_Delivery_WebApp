package com.tap.model;
import java.sql.Timestamp;


public class UserRegistration {
	
	private String username;
	private String password;
	private String email;
	
	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	private String phone;
	private Timestamp lastLoginDate;
	private Timestamp createdDate;
	
	public UserRegistration() {
		// TODO Auto-generated constructor stub
	}

	public UserRegistration(String username, String email, String phone, String password) {
		super();
		this.username = username;
		this.email = email;
		this.password = password;
		this.phone = phone;
	}

	

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public Timestamp getLastLoginDate() {
		return lastLoginDate;
	}

	public void setLastLoginDate(Timestamp lastLoginDate) {
		this.lastLoginDate = lastLoginDate;
	}

	public Timestamp getCreatedDate() {
		return createdDate;
	}

	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}

	@Override
	public String toString() {
		return "UserRegistration [" +" username=" + username + ", password=" + password + ", phone=" + phone
				+ ", lastLoginDate=" + lastLoginDate + ", createdDate=" + createdDate + "]";
	}
	
}
