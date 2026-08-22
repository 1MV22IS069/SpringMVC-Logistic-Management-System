package com.crimsonlogic.logisticmanagementusingspringmvc.exception;

public class ResourceNotFoundException extends RuntimeException {

    public ResourceNotFoundException(String message) {
        super(message);
    }
}