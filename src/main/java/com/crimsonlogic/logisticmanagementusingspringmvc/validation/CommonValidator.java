package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;

import org.springframework.stereotype.Component;

@Component
public class CommonValidator {

	private static final String NAME_REGEX = "^[A-Za-z]+(?:[ '-][A-Za-z]+)*$";

	private static final String PHONE_REGEX = "^[0-9]{10}$";

	private static final String EMAIL_REGEX = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$";

	private static final String VEHICLE_NUMBER_REGEX = "^[A-Z]{2}[0-9]{2}[A-Z]{1,2}[0-9]{4}$";

	private static final String LICENSE_NUMBER_REGEX = "^[A-Z0-9-]{5,20}$";
	private static final String PASSWORD_REGEX = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[^A-Za-z0-9]).{8,}$";

	public void validateName(String name) {

		if (name == null || name.trim().isEmpty()) {
			throw new ValidationException("Name is required");
		}

		if (!name.matches(NAME_REGEX)) {
			throw new ValidationException("Name must contain only alphabets and valid spaces");
		}
	}

	public void validatePhone(String phone) {

		if (phone == null || phone.trim().isEmpty()) {
			throw new ValidationException("Phone number is required");
		}

		if (!phone.matches(PHONE_REGEX)) {
			throw new ValidationException("Phone number must contain exactly 10 digits");
		}
	}

	public void validateEmail(String email) {

		if (email == null || email.trim().isEmpty()) {
			throw new ValidationException("Email is required");
		}

		if (!email.matches(EMAIL_REGEX)) {
			throw new ValidationException("Please enter a valid email address");
		}
	}

	public void validateVehicleNumber(String vehicleNumber) {

		if (vehicleNumber == null || vehicleNumber.trim().isEmpty()) {
			throw new ValidationException("Vehicle registration number is required");
		}

		if (!vehicleNumber.matches(VEHICLE_NUMBER_REGEX)) {
			throw new ValidationException("Invalid vehicle registration number format");
		}
	}

	public void validateLicenseNumber(String licenseNumber) {

		if (licenseNumber == null || licenseNumber.trim().isEmpty()) {
			throw new ValidationException("License number is required");
		}

		if (!licenseNumber.matches(LICENSE_NUMBER_REGEX)) {
			throw new ValidationException("Invalid license number format");
		}
	}

	public void validatePassword(String password) {

		if (password == null || password.trim().isEmpty()) {
			throw new ValidationException("Password is required");
		}

		if (!password.matches(PASSWORD_REGEX)) {
			throw new ValidationException("Password must be at least 8 characters and contain "
					+ "at least one uppercase letter, one lowercase letter, "
					+ "one number, and one special character");
		}
	}
}