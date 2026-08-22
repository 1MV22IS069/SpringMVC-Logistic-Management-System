package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;

import java.util.List;

public interface IShipmentService {

    void createShipment(Shipment shipment);

    Shipment getById(Integer shipmentId);

    Shipment getByCode(String shipmentCode);

    List<Shipment> getAll();

    List<Shipment> getByCustomerId(Integer customerId);

    List<Shipment> getByDriverId(Integer driverId);

    void updateStatus(Integer shipmentId, String status);
    List<Shipment> getDriverShipments(String username);
    void confirmShipment(Integer shipmentId);

    void pickupShipment(Integer shipmentId);

    void deliverShipment(Integer shipmentId);
}