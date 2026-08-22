package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface WarehouseMapper {

	void insertWarehouse(Warehouse warehouse);

	Warehouse findById(@Param("warehouseId") Integer warehouseId);

	Warehouse findByCargoId(@Param("cargoId") Integer cargoId);

	List<Warehouse> findAll();

	void updateWarehouse(Warehouse warehouse);

	void softDeleteWarehouse(@Param("warehouseId") Integer warehouseId);

	List<Warehouse> findAllActive();

	void updateStatus(@Param("warehouseId") Integer warehouseId, @Param("status") String status);
}