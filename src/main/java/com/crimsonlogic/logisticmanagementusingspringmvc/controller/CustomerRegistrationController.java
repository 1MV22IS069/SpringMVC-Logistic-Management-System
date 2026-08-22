package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.CustomerRegistration;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICustomerService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class CustomerRegistrationController {

	private final ICustomerService customerService;

	public CustomerRegistrationController(ICustomerService customerService) {
		this.customerService = customerService;
	}

	@GetMapping("/register")
	public String showRegistrationPage(Model model) {

		model.addAttribute("customerRegistration", new CustomerRegistration());

		return "customer/register";
	}

	@PostMapping("/register")
	public String registerCustomer(@ModelAttribute("customerRegistration") CustomerRegistration registration,
			Model model) {

		try {

			customerService.registerCustomer(registration);

			return "redirect:/login?registered=true";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException|DuplicateResourceException| IllegalArgumentException | IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			return "customer/register";
		}
	}
}