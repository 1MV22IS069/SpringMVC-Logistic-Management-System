package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;

import org.springframework.stereotype.Component;

@Component
public class CargoValidator {

	public void validateForCreation(Cargo cargo) {

		if (cargo == null) {
			throw new ValidationException("Cargo cannot be null");
		}

		if (cargo.getSource() == null || cargo.getSource().trim().isEmpty()) {

			throw new ValidationException("Cargo source is required");
		}

		if (cargo.getDestination() == null || cargo.getDestination().trim().isEmpty()) {

			throw new ValidationException("Cargo destination is required");
		}

		if (cargo.getWeight() == null || cargo.getWeight().signum() <= 0) {

			throw new ValidationException("Cargo weight must be greater than zero");
		}

		if (cargo.getQuantity() == null || cargo.getQuantity() <= 0) {

			throw new ValidationException("Cargo quantity must be greater than zero");
		}
	}
}