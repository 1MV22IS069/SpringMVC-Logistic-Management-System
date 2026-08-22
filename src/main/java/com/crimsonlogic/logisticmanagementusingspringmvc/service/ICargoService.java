package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;

import java.util.List;

public interface ICargoService {

	void createCargo(Cargo cargo, String username);

	List<Cargo> getCustomerCargo(String username);

	Cargo getCustomerCargoById(Integer cargoId, String username);

	void updateCargo(Cargo cargo, String username);

	void deleteCargo(Integer cargoId, String username);
	List<Cargo> getAllCargo();
	List<Cargo> getCargoByCustomerId(Integer customerId);
}