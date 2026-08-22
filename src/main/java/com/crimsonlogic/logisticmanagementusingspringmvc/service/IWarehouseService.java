package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;

import java.util.List;

public interface IWarehouseService {

	void receiveCargo(Warehouse warehouse);

	Warehouse getById(Integer warehouseId);

	Warehouse getByCargoId(Integer cargoId);

	List<Warehouse> getAll();

	void updateWarehouse(Warehouse warehouse);

	void deleteWarehouse(Integer warehouseId);
}