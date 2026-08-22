package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CargoMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.WarehouseMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.CargoStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.WarehouseStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IWarehouseService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class WarehouseService implements IWarehouseService {

	private final WarehouseMapper warehouseMapper;
	private final CargoMapper cargoMapper;

	public WarehouseService(WarehouseMapper warehouseMapper, CargoMapper cargoMapper) {

		this.warehouseMapper = warehouseMapper;
		this.cargoMapper = cargoMapper;
	}

	@Override
	@Transactional
	public void receiveCargo(Warehouse warehouse) {

		if (warehouse == null) {
			throw new ValidationException("Warehouse cannot be null");
		}

		if (warehouse.getCargoId() == null) {
			throw new ValidationException("Cargo is required");
		}

		Cargo cargo = cargoMapper.findById(warehouse.getCargoId());

		if (cargo == null) {
			throw new ResourceNotFoundException("Cargo not found with ID: " + warehouse.getCargoId());
		}

		if (!Boolean.TRUE.equals(cargo.getActive())) {
			throw new BusinessException("Cargo is inactive");
		}

		Warehouse existing = warehouseMapper.findByCargoId(warehouse.getCargoId());

		if (existing != null) {
			throw new BusinessException("Cargo is already registered in warehouse");
		}

		warehouse.setWarehouseCode(generateWarehouseCode());

		warehouse.setStatus(WarehouseStatus.RECEIVED.name());

		warehouse.setActive(true);

		warehouseMapper.insertWarehouse(warehouse);

		/*
		 * Update cargo status only after warehouse record is successfully created.
		 */
		cargo.setStatus(CargoStatus.AT_WAREHOUSE.name());

		cargoMapper.updateCargoStatus(cargo);
	}

	@Override
	public Warehouse getById(Integer warehouseId) {

		if (warehouseId == null) {
			throw new ValidationException("Warehouse ID is required");
		}

		Warehouse warehouse = warehouseMapper.findById(warehouseId);

		if (warehouse == null) {
			throw new ResourceNotFoundException("Warehouse record not found with ID: " + warehouseId);
		}

		return warehouse;
	}

	@Override
	public Warehouse getByCargoId(Integer cargoId) {

		if (cargoId == null) {
			throw new ValidationException("Cargo ID is required");
		}

		Warehouse warehouse = warehouseMapper.findByCargoId(cargoId);

		if (warehouse == null) {
			throw new ResourceNotFoundException("Warehouse record not found for cargo ID: " + cargoId);
		}

		return warehouse;
	}

	@Override
	public List<Warehouse> getAll() {

		return warehouseMapper.findAll();
	}

	@Override
	@Transactional
	public void updateWarehouse(Warehouse warehouse) {

		if (warehouse == null) {
			throw new ValidationException("Warehouse cannot be null");
		}

		if (warehouse.getWarehouseId() == null) {
			throw new ValidationException("Warehouse ID is required");
		}

		Warehouse existing = warehouseMapper.findById(warehouse.getWarehouseId());

		if (existing == null) {
			throw new ResourceNotFoundException("Warehouse record not found with ID: " + warehouse.getWarehouseId());
		}

		warehouseMapper.updateWarehouse(warehouse);
	}

	@Override
	@Transactional
	public void deleteWarehouse(Integer warehouseId) {

		if (warehouseId == null) {
			throw new ValidationException("Warehouse ID is required");
		}

		Warehouse existing = warehouseMapper.findById(warehouseId);

		if (existing == null) {
			throw new ResourceNotFoundException("Warehouse record not found with ID: " + warehouseId);
		}

		warehouseMapper.softDeleteWarehouse(warehouseId);
	}

	private String generateWarehouseCode() {

		long timestamp = System.currentTimeMillis();

		return "WH_" + timestamp;
	}
}