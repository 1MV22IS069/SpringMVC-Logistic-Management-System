package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CargoMapper {

	void insertCargo(Cargo cargo);

	List<Cargo> findByCustomerId(@Param("customerId") Integer customerId);

	Cargo findById(@Param("cargoId") Integer cargoId);

	Cargo findByCargoCode(@Param("cargoCode") String cargoCode);

	void updateCargo(Cargo cargo);

	void softDeleteCargo(@Param("cargoId") Integer cargoId);

	void updateCargoStatus(Cargo cargo);

	List<Cargo> findAll();

	void updateStatus(@Param("cargoId") Integer cargoId, @Param("status") String status);
}