package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IDriverService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IVehicleService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/vehicle")
public class VehicleController {

	private final IVehicleService vehicleService;
	private final IDriverService driverService;

	public VehicleController(IVehicleService vehicleService, IDriverService driverService) {

		this.vehicleService = vehicleService;
		this.driverService = driverService;
	}

	@GetMapping
	public String listVehicles(Model model) {

		model.addAttribute("vehicleList", vehicleService.getAll());

		return "admin/vehicle-list";
	}

	@GetMapping("/add")
	public String showAddForm(Model model) {

		model.addAttribute("vehicle", new Vehicle());

		return "admin/vehicle-form";
	}

	@PostMapping("/add")
	public String createVehicle(@ModelAttribute("vehicle") Vehicle vehicle, Model model) {

		try {

			vehicleService.createVehicle(vehicle);

			return "redirect:/admin/vehicle";

		} catch (ValidationException | ResourceNotFoundException | BusinessException | DuplicateResourceException
				| IllegalArgumentException e) {

			model.addAttribute("error", e.getMessage());

			return "admin/vehicle-form";
		}
	}

	@GetMapping("/edit/{id}")
	public String showEditForm(@PathVariable("id") Integer vehicleId, Model model) {

		Vehicle vehicle = vehicleService.getById(vehicleId);

		if (vehicle == null) {

			return "redirect:/admin/vehicle";
		}

		model.addAttribute("vehicle", vehicle);

		return "admin/vehicle-edit";
	}

	@PostMapping("/edit")
	public String updateVehicle(@ModelAttribute("vehicle") Vehicle vehicle, Model model) {

		try {

			vehicleService.updateVehicle(vehicle);

			return "redirect:/admin/vehicle";

		} catch (ValidationException | ResourceNotFoundException | BusinessException |DuplicateResourceException
				| IllegalArgumentException e) {

			model.addAttribute("error", e.getMessage());

			return "admin/vehicle-edit";
		}
	}

	@PostMapping("/delete/{id}")
	public String deleteVehicle(@PathVariable("id") Integer vehicleId, Model model) {

		try {

			vehicleService.deleteVehicle(vehicleId);

			return "redirect:/admin/vehicle";

		} catch (IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			model.addAttribute("vehicleList", vehicleService.getAll());

			return "admin/vehicle-list";
		}
	}

	@GetMapping("/assign-driver/{id}")
	public String showAssignDriverForm(@PathVariable("id") Integer vehicleId, Model model) {

		Vehicle vehicle = vehicleService.getById(vehicleId);

		if (vehicle == null) {
			return "redirect:/admin/vehicle";
		}

		model.addAttribute("vehicle", vehicle);

		model.addAttribute("driverList", driverService.getAvailableDrivers());

		return "admin/vehicle-assign-driver";
	}

	@PostMapping("/assign-driver")
	public String assignDriver(@RequestParam("vehicleId") Integer vehicleId, @RequestParam("driverId") Integer driverId,
			Model model) {

		try {

			vehicleService.assignDriver(vehicleId, driverId);

			return "redirect:/admin/vehicle";

		} catch (ValidationException | ResourceNotFoundException | BusinessException | DuplicateResourceException
				| IllegalArgumentException | IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			Vehicle vehicle = vehicleService.getById(vehicleId);

			model.addAttribute("vehicle", vehicle);

			model.addAttribute("driverList", driverService.getAvailableDrivers());

			return "admin/vehicle-assign-driver";
		}
	}

	@PostMapping("/unassign-driver/{id}")
	public String unassignDriver(@PathVariable("id") Integer vehicleId, Model model) {

		try {

			vehicleService.unassignDriver(vehicleId);

			return "redirect:/admin/vehicle";

		} catch (ValidationException | ResourceNotFoundException | BusinessException | DuplicateResourceException
				| IllegalArgumentException | IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			model.addAttribute("vehicleList", vehicleService.getAll());

			return "admin/vehicle-list";
		}
	}
}