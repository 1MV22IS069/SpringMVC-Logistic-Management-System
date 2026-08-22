package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;

import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface PaymentMapper {

	void insertPayment(Payment payment);

	Payment findById(@Param("paymentId") Integer paymentId);

	Payment findByCode(@Param("paymentCode") String paymentCode);

	Payment findByShipmentId(@Param("shipmentId") Integer shipmentId);

	List<Payment> findByCustomerId(@Param("customerId") Integer customerId);

	List<Payment> findAll();

	void updatePaymentStatus(@Param("paymentId") Integer paymentId, @Param("status") String status);

	void markPaymentAsPaid(@Param("paymentId") Integer paymentId, @Param("paymentMethod") String paymentMethod,
			@Param("transactionReference") String transactionReference);

	void verifyPayment(@Param("paymentId") Integer paymentId);
}