package com.crimsonlogic.logisticmanagementusingspringmvc.exception;

public class BusinessException extends RuntimeException {

    public BusinessException(String message) {
        super(message);
    }
}