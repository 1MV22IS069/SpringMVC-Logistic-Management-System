package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface VehicleMapper {

	void insertVehicle(Vehicle vehicle);

	Vehicle findById(@Param("vehicleId") Integer vehicleId);

	Vehicle findByCode(@Param("vehicleCode") String vehicleCode);

	Vehicle findByRegistrationNumber(@Param("registrationNumber") String registrationNumber);

	List<Vehicle> findAll();

	List<Vehicle> findAvailableVehicles();

	void updateVehicle(Vehicle vehicle);

	void assignDriver(@Param("vehicleId") Integer vehicleId, @Param("driverId") Integer driverId);

	void unassignDriver(@Param("vehicleId") Integer vehicleId);

	void softDeleteVehicle(@Param("vehicleId") Integer vehicleId);

	Vehicle findByDriverId(Integer driverId);

	void updateStatus(@Param("vehicleId") Integer vehicleId, @Param("status") String status);
}