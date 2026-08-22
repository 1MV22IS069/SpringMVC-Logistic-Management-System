package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;

import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface DriverMapper {

	void insertDriver(Driver driver);

	List<Driver> findAll();

	List<Driver> findAllActive();

	Driver findById(@Param("driverId") Integer driverId);

	Driver findByCode(@Param("driverCode") String driverCode);

	List<Driver> findAvailableDrivers();

	Driver findByUserId(@Param("userId") Integer userId);
	
	Driver findByUsername(@Param("username") String username);

	Driver findByLicenseNumber(@Param("licenseNumber") String licenseNumber);

	void update(Driver driver);

	void deactivate(@Param("driverId") Integer driverId);
	Vehicle findVehicleByDriverId(@Param("driverId") Integer driverId);
	void updateStatus(@Param("driverId") Integer driverId, @Param("status") String status);
}