package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CustomerMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.PaymentMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.ShipmentMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.PaymentStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.ShipmentStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IPaymentService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
public class PaymentService implements IPaymentService {

	private final PaymentMapper paymentMapper;
	private final ShipmentMapper shipmentMapper;
	private final CustomerMapper customerMapper;
	private final ShipmentService shipmentService;

	public PaymentService(PaymentMapper paymentMapper, ShipmentMapper shipmentMapper, CustomerMapper customerMapper,
			ShipmentService shipmentService) {

		this.paymentMapper = paymentMapper;
		this.shipmentMapper = shipmentMapper;
		this.customerMapper = customerMapper;
		this.shipmentService = shipmentService;
	}

	@Override
	@Transactional
	public void createPaymentForShipment(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		Payment existingPayment = paymentMapper.findByShipmentId(shipmentId);

		if (existingPayment != null) {
			throw new BusinessException("Payment already exists for shipment ID: " + shipmentId);
		}

		if (shipment.getShippingCost() == null || shipment.getShippingCost().signum() <= 0) {

			throw new BusinessException("Shipment does not have a valid shipping cost");
		}

		Payment payment = new Payment();

		/*
		 * Code generation unchanged.
		 */
		payment.setPaymentCode("PAY_" + UUID.randomUUID());

		payment.setShipmentId(shipment.getShipmentId());

		payment.setCustomerId(shipment.getCustomerId());

		payment.setAmount(shipment.getShippingCost());

		payment.setStatus(PaymentStatus.PENDING);

		payment.setActive(true);

		paymentMapper.insertPayment(payment);
	}

	@Override
	public Payment getById(Integer paymentId) {

		if (paymentId == null) {
			throw new ValidationException("Payment ID is required");
		}

		Payment payment = paymentMapper.findById(paymentId);

		if (payment == null) {
			throw new ResourceNotFoundException("Payment not found with ID: " + paymentId);
		}

		return payment;
	}

	@Override
	public Payment getByShipmentId(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Payment payment = paymentMapper.findByShipmentId(shipmentId);

		if (payment == null) {
			throw new ResourceNotFoundException("Payment not found for shipment ID: " + shipmentId);
		}

		return payment;
	}

	@Override
	public List<Payment> getAllPayments() {

		return paymentMapper.findAll();
	}

	@Override
	public List<Payment> getCustomerPayments(String username) {

		if (username == null || username.trim().isEmpty()) {

			throw new ValidationException("Username is required");
		}

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new ResourceNotFoundException("Customer not found for username: " + username);
		}

		return paymentMapper.findByCustomerId(customer.getCustomerId());
	}

	@Override
	@Transactional
	public void makePayment(Integer paymentId, String paymentMethod, String transactionReference, String username) {

		if (paymentId == null) {
			throw new ValidationException("Payment ID is required");
		}

		if (username == null || username.trim().isEmpty()) {

			throw new ValidationException("Username is required");
		}

		if (paymentMethod == null || paymentMethod.trim().isEmpty()) {

			throw new ValidationException("Payment method is required");
		}

		if (transactionReference == null || transactionReference.trim().isEmpty()) {

			throw new ValidationException("Transaction reference is required");
		}

		Payment payment = paymentMapper.findById(paymentId);

		if (payment == null) {
			throw new ResourceNotFoundException("Payment not found with ID: " + paymentId);
		}

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new ResourceNotFoundException("Customer not found for username: " + username);
		}

		/*
		 * Security check:
		 *
		 * Customer can only pay his own payment.
		 */
		if (!customer.getCustomerId().equals(payment.getCustomerId())) {

			throw new BusinessException("You are not authorized to pay this payment");
		}

		if (payment.getStatus() != PaymentStatus.PENDING) {

			throw new BusinessException("Payment is not pending");
		}

		paymentMapper.markPaymentAsPaid(paymentId, paymentMethod, transactionReference);

		shipmentMapper.updateStatus(payment.getShipmentId(), ShipmentStatus.PAYMENT_PAID.name());
	}

	@Override
	@Transactional
	public void verifyPayment(Integer paymentId) {

		if (paymentId == null) {
			throw new ValidationException("Payment ID is required");
		}

		Payment payment = paymentMapper.findById(paymentId);

		if (payment == null) {
			throw new ResourceNotFoundException("Payment not found with ID: " + paymentId);
		}

		if (payment.getStatus() != PaymentStatus.PAID) {

			throw new BusinessException("Only paid payments can be verified");
		}

		paymentMapper.verifyPayment(paymentId);

		/*
		 * Once payment is verified, shipment becomes CONFIRMED.
		 */
		shipmentService.confirmShipment(payment.getShipmentId());
	}
}