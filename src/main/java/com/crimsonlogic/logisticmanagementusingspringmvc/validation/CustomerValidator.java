package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.CustomerRegistration;

import org.springframework.stereotype.Component;

@Component
public class CustomerValidator {

    private final CommonValidator commonValidator;

    public CustomerValidator(CommonValidator commonValidator) {
        this.commonValidator = commonValidator;
    }

    public void validateRegistration(CustomerRegistration registration) {

        if (registration == null) {
            throw new ValidationException(
                    "Registration details are required");
        }

        if (registration.getUsername() == null
                || registration.getUsername().trim().isEmpty()) {

            throw new ValidationException("Username is required");
        }

        commonValidator.validatePassword(registration.getPassword());

        commonValidator.validateName(registration.getFullName());

        commonValidator.validatePhone(registration.getPhone());

        commonValidator.validateEmail(registration.getEmail());
    }
}