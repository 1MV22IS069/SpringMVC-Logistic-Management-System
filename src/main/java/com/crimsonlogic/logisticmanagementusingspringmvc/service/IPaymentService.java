package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;

import java.util.List;

public interface IPaymentService {

    void createPaymentForShipment(Integer shipmentId);

    Payment getById(Integer paymentId);

    Payment getByShipmentId(Integer shipmentId);

    List<Payment> getCustomerPayments(String username);

    List<Payment> getAllPayments();

    void makePayment(
            Integer paymentId,
            String paymentMethod,
            String transactionReference,
            String username
    );

    void verifyPayment(Integer paymentId);
}