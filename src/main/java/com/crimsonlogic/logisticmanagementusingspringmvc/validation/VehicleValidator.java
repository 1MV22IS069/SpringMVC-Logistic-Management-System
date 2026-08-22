package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;

import org.springframework.stereotype.Component;

@Component
public class VehicleValidator {


    private static final String VEHICLE_NUMBER_REGEX =
            "^[A-Z]{2}[0-9]{2}[A-Z]{1,2}[0-9]{4}$";

    public void validateForCreation(Vehicle vehicle) {

        // Vehicle object validation
        if (vehicle == null) {
            throw new ValidationException("Vehicle details are required");
        }

        // Registration number validation
        if (vehicle.getRegistrationNumber() == null
                || vehicle.getRegistrationNumber().trim().isEmpty()) {

            throw new ValidationException(
                    "Vehicle registration number is required");
        }

        String registrationNumber =
                vehicle.getRegistrationNumber().trim().toUpperCase();

        if (!registrationNumber.matches(VEHICLE_NUMBER_REGEX)) {

            throw new ValidationException(
                    "Invalid vehicle registration number. "
                    + "Example: KA01AB1234");
        }

        // Store normalized value
        vehicle.setRegistrationNumber(registrationNumber);

        // Vehicle type validation
        if (vehicle.getVehicleType() == null
                || vehicle.getVehicleType().trim().isEmpty()) {

            throw new ValidationException("Vehicle type is required");
        }

        // Vehicle capacity validation
        if (vehicle.getCapacity() == null
                || vehicle.getCapacity().signum() <= 0) {

            throw new ValidationException(
                    "Vehicle capacity must be greater than zero");
        }
    }
}