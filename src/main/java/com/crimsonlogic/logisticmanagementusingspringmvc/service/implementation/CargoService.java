package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CargoMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CustomerMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.CargoStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICargoService;
import com.crimsonlogic.logisticmanagementusingspringmvc.validation.CargoValidator;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
public class CargoService implements ICargoService {

	private final CargoMapper cargoMapper;
	private final CustomerMapper customerMapper;
	private final CargoValidator cargoValidator;

	public CargoService(CargoMapper cargoMapper, CustomerMapper customerMapper,CargoValidator cargoValidator) {

		this.cargoMapper = cargoMapper;
		this.customerMapper = customerMapper;
		this.cargoValidator=cargoValidator;
	}

	@Override
	@Transactional
	public void createCargo(Cargo cargo, String username) {

	    cargoValidator.validateForCreation(cargo);

	    Customer customer =
	            customerMapper.findByUsername(username);

	    if (customer == null) {
	        throw new ResourceNotFoundException(
	            "Customer not found for username: " + username
	        );
	    }

	    cargo.setCustomerId(customer.getCustomerId());

	    cargo.setCargoCode("CAR_" + java.util.UUID.randomUUID());

	    cargo.setStatus(CargoStatus.REQUESTED.name());
	    cargo.setActive(true);

	    
	    try {

	    	cargoMapper.insertCargo(cargo);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "Cargo already exists."
	        );
	    }
	}

	@Override
	public List<Cargo> getCustomerCargo(String username) {

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new IllegalArgumentException("Customer not found");
		}

		return cargoMapper.findByCustomerId(customer.getCustomerId());
	}

	@Override
	public Cargo getCustomerCargoById(Integer cargoId, String username) {

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new IllegalArgumentException("Customer not found");
		}

		Cargo cargo = cargoMapper.findById(cargoId);

		if (cargo == null) {
			return null;
		}

		if (!cargo.getCustomerId().equals(customer.getCustomerId())) {

			throw new SecurityException("You are not authorized to access this cargo");
		}

		return cargo;
	}

	@Override
	@Transactional
	public void updateCargo(Cargo cargo, String username) {

		Cargo existing = getCustomerCargoById(cargo.getCargoId(), username);

		if (existing == null) {
			throw new IllegalArgumentException("Cargo not found");
		}

		cargoMapper.updateCargo(cargo);
	}

	@Override
	@Transactional
	public void deleteCargo(Integer cargoId, String username) {

		Cargo existing = getCustomerCargoById(cargoId, username);

		if (existing == null) {
			throw new IllegalArgumentException("Cargo not found");
		}

		cargoMapper.softDeleteCargo(cargoId);
	}
	@Override
	public List<Cargo> getAllCargo() {

	    return cargoMapper.findAll();
	}
	@Override
	public List<Cargo> getCargoByCustomerId(Integer customerId) {

	    if (customerId == null) {
	        throw new IllegalArgumentException("Customer ID is required");
	    }

	    return cargoMapper.findByCustomerId(customerId);
	}
}