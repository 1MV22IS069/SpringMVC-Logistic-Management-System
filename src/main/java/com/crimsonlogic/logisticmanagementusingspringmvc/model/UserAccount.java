package com.crimsonlogic.logisticmanagementusingspringmvc.model;

import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.Role;

public class UserAccount {

	private Integer userId;

	private String username;

	private String password;

	private Role role;

	private Boolean enabled;

	public UserAccount() {
	}

	public Integer getUserId() {
		return userId;
	}

	public void setUserId(Integer userId) {
		this.userId = userId;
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

	public Role getRole() {
		return role;
	}

	public void setRole(Role role) {
		this.role = role;
	}

	public Boolean getEnabled() {
		return enabled;
	}

	public void setEnabled(Boolean enabled) {
		this.enabled = enabled;
	}
}
