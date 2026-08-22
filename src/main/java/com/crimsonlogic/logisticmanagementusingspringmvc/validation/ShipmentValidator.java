package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.VehicleStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;

public class ShipmentValidator {

	public static void validateRequiredFields(Shipment shipment) {

		if (shipment.getCustomerId() == null) {
			throw new ValidationException("Customer is required");
		}

		if (shipment.getCargoId() == null) {
			throw new ValidationException("Cargo is required");
		}

		if (shipment.getWarehouseId() == null) {
			throw new ValidationException("Warehouse is required");
		}

		if (shipment.getVehicleId() == null) {
			throw new ValidationException("Vehicle is required");
		}
	}

	public static void validateVehicleAvailability(Vehicle vehicle) {

		if (vehicle.getStatus() == null || !(VehicleStatus.AVAILABLE.equals(vehicle.getStatus())
				|| VehicleStatus.ASSIGNED.equals(vehicle.getStatus()))) {

			throw new BusinessException("Vehicle is not available for shipment");
		}
	}

	public static void validateCargoDetails(Cargo cargo) {

		if (cargo.getWeight() == null || cargo.getWeight().signum() <= 0) {

			throw new ValidationException("Cargo weight must be greater than zero");
		}

		if (cargo.getQuantity() == null || cargo.getQuantity() <= 0) {

			throw new ValidationException("Cargo quantity must be greater than zero");
		}

		if (cargo.getSource() == null || cargo.getSource().trim().isEmpty()) {

			throw new ValidationException("Cargo source is required");
		}

		if (cargo.getDestination() == null || cargo.getDestination().trim().isEmpty()) {

			throw new ValidationException("Cargo destination is required");
		}
	}

	public static void validateVehicleCapacity(Cargo cargo, Vehicle vehicle) {

		if (vehicle.getCapacity() == null || vehicle.getCapacity().signum() <= 0) {

			throw new BusinessException("Vehicle capacity is invalid");
		}

		if (cargo.getWeight().compareTo(vehicle.getCapacity()) > 0) {

			throw new BusinessException("Cargo weight exceeds vehicle capacity");
		}
	}
}