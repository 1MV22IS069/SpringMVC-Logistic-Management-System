package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.DriverMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.VehicleMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.DriverStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.VehicleStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IVehicleService;
import com.crimsonlogic.logisticmanagementusingspringmvc.validation.VehicleValidator;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
public class VehicleService implements IVehicleService {

	private final VehicleMapper vehicleMapper;
	private final DriverMapper driverMapper;
	private final VehicleValidator vehicleValidator;

	public VehicleService(VehicleMapper vehicleMapper, DriverMapper driverMapper, VehicleValidator vehicleValidator) {

		this.vehicleMapper = vehicleMapper;
		this.driverMapper = driverMapper;
		this.vehicleValidator = vehicleValidator;
	}

	@Override
	@Transactional
	public void createVehicle(Vehicle vehicle) {

		// All input validation happens here
		vehicleValidator.validateForCreation(vehicle);

		// Business validation
		Vehicle existing = vehicleMapper.findByRegistrationNumber(vehicle.getRegistrationNumber());

		if (existing != null) {
			throw new BusinessException(
					"Vehicle with registration number " + vehicle.getRegistrationNumber() + " already exists");
		}

		vehicle.setVehicleCode("VEH" + UUID.randomUUID());

		vehicle.setStatus(VehicleStatus.UNASSIGNED);

		vehicle.setActive(true);

		vehicle.setDriverId(null);

		
		try {

			vehicleMapper.insertVehicle(vehicle);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "Vehicle number already exist"
	        );
	    }
	}

	@Override
	public Vehicle getById(Integer vehicleId) {

		if (vehicleId == null) {
			throw new ValidationException("Vehicle ID is required");
		}

		Vehicle vehicle = vehicleMapper.findById(vehicleId);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + vehicleId);
		}

		return vehicle;
	}

	@Override
	public Vehicle getByCode(String vehicleCode) {

		if (vehicleCode == null || vehicleCode.trim().isEmpty()) {
			throw new ValidationException("Vehicle code is required");
		}

		Vehicle vehicle = vehicleMapper.findByCode(vehicleCode);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with code: " + vehicleCode);
		}

		return vehicle;
	}

	@Override
	public Vehicle getByRegistrationNumber(String registrationNumber) {

		if (registrationNumber == null || registrationNumber.trim().isEmpty()) {

			throw new ValidationException("Vehicle registration number is required");
		}

		Vehicle vehicle = vehicleMapper.findByRegistrationNumber(registrationNumber);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with registration number: " + registrationNumber);
		}

		return vehicle;
	}

	@Override
	public List<Vehicle> getAll() {

		return vehicleMapper.findAll();
	}

	@Override
	public List<Vehicle> getAvailableVehicles() {

		return vehicleMapper.findAvailableVehicles();
	}

	@Override
	@Transactional
	public void updateVehicle(Vehicle vehicle) {

		if (vehicle == null) {
			throw new ValidationException("Vehicle cannot be null");
		}

		if (vehicle.getVehicleId() == null) {
			throw new ValidationException("Vehicle ID is required");
		}

		Vehicle existing = vehicleMapper.findById(vehicle.getVehicleId());

		if (existing == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + vehicle.getVehicleId());
		}

		
		try {

			vehicleMapper.updateVehicle(vehicle);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "Vehicle number already exist"
	        );
	    }
		
	}

	@Override
	@Transactional
	public void deleteVehicle(Integer vehicleId) {

		if (vehicleId == null) {
			throw new ValidationException("Vehicle ID is required");
		}

		Vehicle existing = vehicleMapper.findById(vehicleId);

		if (existing == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + vehicleId);
		}

		if (existing.getDriverId() != null) {
			throw new BusinessException("Vehicle cannot be deleted while assigned to a driver");
		}

		vehicleMapper.softDeleteVehicle(vehicleId);
	}

	@Override
	@Transactional
	public void assignDriver(Integer vehicleId, Integer driverId) {

		if (vehicleId == null) {
			throw new ValidationException("Vehicle ID is required");
		}

		if (driverId == null) {
			throw new ValidationException("Driver ID is required");
		}

		Vehicle vehicle = vehicleMapper.findById(vehicleId);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + vehicleId);
		}

		Driver driver = driverMapper.findById(driverId);

		if (driver == null) {
			throw new ResourceNotFoundException("Driver not found with ID: " + driverId);
		}

		if (!Boolean.TRUE.equals(driver.getActive())) {
			throw new BusinessException("Cannot assign an inactive driver");
		}

		if (driver.getStatus() != DriverStatus.ACTIVE) {
			throw new BusinessException("Driver is not available for assignment");
		}

		if (vehicle.getDriverId() != null) {
			throw new BusinessException("Vehicle is already assigned to a driver");
		}

		Vehicle driverVehicle = driverMapper.findVehicleByDriverId(driverId);

		if (driverVehicle != null) {
			throw new BusinessException("Driver is already assigned to another vehicle");
		}

		vehicleMapper.assignDriver(vehicleId, driverId);
	}

	@Override
	@Transactional
	public void unassignDriver(Integer vehicleId) {

		if (vehicleId == null) {
			throw new ValidationException("Vehicle ID is required");
		}

		Vehicle vehicle = vehicleMapper.findById(vehicleId);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + vehicleId);
		}

		if (vehicle.getDriverId() == null) {
			throw new BusinessException("Vehicle is not assigned to any driver");
		}
		if (VehicleStatus.IN_SERVICE.equals(vehicle.getStatus())) {
			throw new BusinessException("Cannot unassign driver while vehicle is in service");
		}

		Integer driverId = vehicle.getDriverId();

		// Remove driver from vehicle
		vehicleMapper.unassignDriver(vehicleId);

		// Make driver available again
		driverMapper.updateStatus(driverId, DriverStatus.ACTIVE.name());
	}

	@Override
	public Vehicle getByDriverId(Integer driverId) {

		if (driverId == null) {
			throw new ValidationException("Driver ID is required");
		}

		Vehicle vehicle = vehicleMapper.findByDriverId(driverId);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found for driver ID: " + driverId);
		}

		return vehicle;
	}

	@Override
	public Vehicle getVehicleByDriverId(Integer driverId) {

		if (driverId == null) {
			throw new ValidationException("Driver ID is required");
		}

		Vehicle vehicle = vehicleMapper.findByDriverId(driverId);

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found for driver ID: " + driverId);
		}

		return vehicle;
	}
}