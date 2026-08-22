package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICargoService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICustomerService;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/customer")
public class CustomerController {

	private final ICustomerService customerService;
	private final ICargoService cargoService;

	public CustomerController(
	        ICustomerService customerService,
	        ICargoService cargoService) {

	    this.customerService = customerService;
	    this.cargoService = cargoService;
	}

    @GetMapping("/cargo")
    public String viewCargo(
            Authentication authentication,
            Model model) {

        String username = authentication.getName();

        model.addAttribute(
                "cargoList",
                cargoService.getCustomerCargo(username)
        );

        return "customer/cargo-list";
    }
    @GetMapping("/cargo/new")
    public String showCargoForm(Model model) {

        model.addAttribute("cargo", new Cargo());

        return "customer/cargo-form";
    }
    
    @PostMapping("/cargo")
    public String createCargo(
            @ModelAttribute("cargo") Cargo cargo,
            Authentication authentication) {

        String username = authentication.getName();

        cargoService.createCargo(cargo, username);

        return "redirect:/customer/cargo";
    }
    @GetMapping("/home")
    public String customerDashboard(
            Authentication authentication,
            Model model) {

        String username = authentication.getName();

        Customer customer =
                customerService.getLoggedInCustomer(username);

        model.addAttribute("customer", customer);

        return "customer/home";
    }
}