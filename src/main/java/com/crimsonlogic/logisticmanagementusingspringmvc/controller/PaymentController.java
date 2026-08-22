package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IPaymentService;

import java.security.Principal;
import java.util.List;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/customer/payment")
public class PaymentController {

	private final IPaymentService paymentService;

	public PaymentController(IPaymentService paymentService) {
		this.paymentService = paymentService;
	}

	// Customer payment list
	@GetMapping
	public String paymentList(Principal principal, Model model) {

		String username = principal.getName();

		List<Payment> paymentList = paymentService.getCustomerPayments(username);

		model.addAttribute("paymentList", paymentList);

		return "customer/payment-list";
	}

	// Show payment form
	@GetMapping("/pay/{paymentId}")
	public String showPaymentForm(@PathVariable Integer paymentId, Principal principal, Model model) {

		Payment payment = paymentService.getById(paymentId);

		if (payment == null) {
			model.addAttribute("error", "Payment not found");
			return "customer/payment-list";
		}

		model.addAttribute("payment", payment);

		return "customer/payment-form";
	}

	// Make payment
	@PostMapping("/pay")
	public String makePayment(@RequestParam Integer paymentId, @RequestParam String paymentMethod,
			@RequestParam String transactionReference, Principal principal, Model model) {

		try {

			paymentService.makePayment(paymentId, paymentMethod, transactionReference, principal.getName());

			return "redirect:/customer/payment";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException|DuplicateResourceException| IllegalArgumentException | IllegalStateException e) {

			Payment payment = paymentService.getById(paymentId);

			model.addAttribute("payment", payment);
			model.addAttribute("error", e.getMessage());

			return "customer/payment-form";
		}
	}
}