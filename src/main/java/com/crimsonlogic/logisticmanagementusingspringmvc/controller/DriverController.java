package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.DriverRegistration;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IDriverService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IVehicleService;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class DriverController {

	private final IDriverService driverService;
	private final IVehicleService vehicleService;

	public DriverController(IDriverService driverService, IVehicleService vehicleService) {
		this.driverService = driverService;
		this.vehicleService = vehicleService;
	}

	// Display driver registration form.
	@GetMapping("/admin/driver/register")
	public String showRegisterForm(Model model) {

		model.addAttribute("driverRegistration", new DriverRegistration());

		return "admin/driver-register";
	}

	// Register a new driver.
	@PostMapping("/admin/driver/register")
	public String registerDriver(@ModelAttribute("driverRegistration") DriverRegistration registration, Model model) {

		try {

			driverService.registerDriver(registration);

			return "redirect:/admin/driver/list";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException| DuplicateResourceException e) {

			model.addAttribute("error", e.getMessage());

			return "admin/driver-register";
		}
	}

	// Display all active drivers.
	@GetMapping("/admin/driver/list")
	public String listDrivers(Model model) {

		model.addAttribute("drivers", driverService.getAllActiveDrivers());

		return "admin/driver-list";
	}

	// Display driver details.
	@GetMapping("/admin/driver/view/{driverId}")
	public String viewDriver(@PathVariable("driverId") Integer driverId, Model model) {

		Driver driver = driverService.getDriverById(driverId);

		if (driver == null) {
			return "redirect:/admin/driver/list";
		}

		model.addAttribute("driver", driver);

		return "admin/driver-view";
	}

	// Display driver edit form.
	@GetMapping("/admin/driver/edit/{driverId}")
	public String showEditForm(@PathVariable("driverId") Integer driverId, Model model) {

		Driver driver = driverService.getDriverById(driverId);

		if (driver == null) {
			return "redirect:/admin/driver/list";
		}

		model.addAttribute("driver", driver);

		return "admin/driver-edit";
	}

	// Update driver details.
	@PostMapping("/admin/driver/update")
	public String updateDriver(@ModelAttribute("driver") Driver driver, Model model) {

		try {

			driverService.updateDriver(driver);

			return "redirect:/admin/driver/list";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException|DuplicateResourceException| IllegalArgumentException | IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			return "admin/driver-edit";
		}
	}

	// Deactivate a driver.
	@PostMapping("/admin/driver/deactivate/{driverId}")
	public String deactivateDriver(@PathVariable("driverId") Integer driverId) {

		driverService.deactivateDriver(driverId);

		return "redirect:/admin/driver/list";
	}

	// Display the logged-in driver's home page.
	@GetMapping("/driver/home")
	public String driverHome(Authentication authentication, Model model) {

		String username = authentication.getName();

		Driver driver = driverService.getLoggedInDriver(username);

		Vehicle vehicle = null;

		if (driver != null) {
			vehicle = vehicleService.getVehicleByDriverId(driver.getDriverId());
		}

		model.addAttribute("driver", driver);
		model.addAttribute("vehicle", vehicle);

		return "driver/driver-home";
	}
}