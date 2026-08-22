package com.crimsonlogic.logisticmanagementusingspringmvc.model;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

public class DriverRegistration {

    private String username;
    private String password;

    private String driverName;
    private String phone;
    private String licenseNumber;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate licenseIssueDate;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate licenseExpiryDate;

    public DriverRegistration() {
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

    public String getDriverName() {
        return driverName;
    }

    public void setDriverName(String driverName) {
        this.driverName = driverName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getLicenseNumber() {
        return licenseNumber;
    }

    public void setLicenseNumber(String licenseNumber) {
        this.licenseNumber = licenseNumber;
    }

	public LocalDate getLicenseIssueDate() {
		return licenseIssueDate;
	}

	public void setLicenseIssueDate(LocalDate licenseIssueDate) {
		this.licenseIssueDate = licenseIssueDate;
	}

	public LocalDate getLicenseExpiryDate() {
		return licenseExpiryDate;
	}

	public void setLicenseExpiryDate(LocalDate licenseExpiryDate) {
		this.licenseExpiryDate = licenseExpiryDate;
	}
}