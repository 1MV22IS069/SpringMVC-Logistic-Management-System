package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.DriverRegistration;

import java.time.LocalDate;

import org.springframework.stereotype.Component;

@Component
public class DriverValidator {

	private final CommonValidator commonValidator;

	public DriverValidator(CommonValidator commonValidator) {
		this.commonValidator = commonValidator;
	}

	public void validateRegistration(DriverRegistration registration) {

		if (registration == null) {
			throw new ValidationException("Driver registration details are required");
		}

		if (registration.getUsername() == null || registration.getUsername().trim().isEmpty()) {

			throw new ValidationException("Username is required");
		}
		validateLicenseDates(registration.getLicenseIssueDate(), registration.getLicenseExpiryDate());

		commonValidator.validatePassword(registration.getPassword());

		commonValidator.validateName(registration.getDriverName());

		commonValidator.validatePhone(registration.getPhone());

		commonValidator.validateLicenseNumber(registration.getLicenseNumber());
	}

	public void validateLicenseDates(LocalDate issueDate, LocalDate expiryDate) {

		if (issueDate == null) {
			throw new ValidationException("License issue date is required");
		}

		if (expiryDate == null) {
			throw new ValidationException("License expiry date is required");
		}
		LocalDate today = LocalDate.now();
		if (!issueDate.isBefore(today)) {
			throw new ValidationException("License issue date must be before today's date");
		}

		if (!expiryDate.isAfter(today)) {
			throw new ValidationException("License expiry date must be after today's date");
		}

		if (!expiryDate.isAfter(issueDate)) {
			throw new ValidationException("License expiry date must be after the issue date");
		}
	}
}