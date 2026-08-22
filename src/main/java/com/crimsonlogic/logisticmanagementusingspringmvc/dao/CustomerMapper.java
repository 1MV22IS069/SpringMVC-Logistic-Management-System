package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;

import java.util.List;

import org.apache.ibatis.annotations.Param;

public interface CustomerMapper {

    void insertCustomer(Customer customer);

    Customer findById(@Param("customerId") Integer customerId);

    Customer findByUserId(@Param("userId") Integer userId);

    Customer findByEmail(@Param("email") String email);

    Customer findByCustomerCode(@Param("customerCode") String customerCode);
    Customer findByUsername(@Param("username") String username);
    List<Customer> findAll();
}