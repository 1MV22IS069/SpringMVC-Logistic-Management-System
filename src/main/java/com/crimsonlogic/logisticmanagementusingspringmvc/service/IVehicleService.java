package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;

import java.util.List;

public interface IVehicleService {

	void createVehicle(Vehicle vehicle);

	Vehicle getById(Integer vehicleId);

	Vehicle getByCode(String vehicleCode);

	Vehicle getByRegistrationNumber(String registrationNumber);

	List<Vehicle> getAll();

	List<Vehicle> getAvailableVehicles();

	void updateVehicle(Vehicle vehicle);

	void deleteVehicle(Integer vehicleId);
	void assignDriver(Integer vehicleId, Integer driverId);

	void unassignDriver(Integer vehicleId);
	Vehicle getByDriverId(Integer driverId);
	Vehicle getVehicleByDriverId(Integer driverId);
}