package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.DriverRegistration;

import java.util.List;

public interface IDriverService {

	void registerDriver(DriverRegistration driverRegistration);

	List<Driver> getAllDrivers();

	List<Driver> getAllActiveDrivers();

	Driver getDriverById(Integer driverId);

	Driver getDriverByCode(String driverCode);

	Driver getDriverByLicenseNumber(String licenseNumber);

	void updateDriver(Driver driver);

	void deactivateDriver(Integer driverId);
	
	Driver getLoggedInDriver(String username);
	List<Driver> getAvailableDrivers();
}