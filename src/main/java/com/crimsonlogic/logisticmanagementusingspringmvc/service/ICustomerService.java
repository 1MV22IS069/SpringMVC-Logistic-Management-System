package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import java.util.List;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.CustomerRegistration;

public interface ICustomerService {

    void registerCustomer(CustomerRegistration registration);

    Customer findById(Integer customerId);

    Customer findByUserId(Integer userId);

    Customer findByEmail(String email);

    Customer findByCustomerCode(String customerCode);
    Customer getLoggedInCustomer(String username);
    List<Customer> getAllCustomers();
}