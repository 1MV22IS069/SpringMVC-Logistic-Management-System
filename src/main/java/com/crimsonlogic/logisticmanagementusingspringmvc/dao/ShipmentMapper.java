package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;

import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ShipmentMapper {

	void insertShipment(Shipment shipment);

	Shipment findById(@Param("shipmentId") Integer shipmentId);

	Shipment findByCode(@Param("shipmentCode") String shipmentCode);

	List<Shipment> findAll();

	List<Shipment> findByCustomerId(@Param("customerId") Integer customerId);

	List<Shipment> findByDriverId(@Param("driverId") Integer driverId);

	void updateStatus(@Param("shipmentId") Integer shipmentId, @Param("status") String status);
	Shipment findByCargoId(Integer cargoId);
}