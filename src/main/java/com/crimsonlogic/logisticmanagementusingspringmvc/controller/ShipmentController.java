package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICargoService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICustomerService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IDriverService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IShipmentService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IVehicleService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IWarehouseService;

import java.util.ArrayList;
import java.util.List;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/shipment")
public class ShipmentController {

	private final IShipmentService shipmentService;
	private final ICustomerService customerService;
	private final ICargoService cargoService;
	private final IWarehouseService warehouseService;
	private final IVehicleService vehicleService;
	private final IDriverService driverService;

	public ShipmentController(IShipmentService shipmentService, ICustomerService customerService,
			ICargoService cargoService, IWarehouseService warehouseService, IVehicleService vehicleService,
			IDriverService driverService) {

		this.shipmentService = shipmentService;
		this.customerService = customerService;
		this.cargoService = cargoService;
		this.warehouseService = warehouseService;
		this.vehicleService = vehicleService;
		this.driverService = driverService;
	}

	// List shipments
	@GetMapping
	public String listShipments(Model model) {

		model.addAttribute("shipmentList", shipmentService.getAll());

		return "admin/shipment-list";
	}

	// Show create form
	@GetMapping("/add")
	public String showAddForm(@RequestParam(value = "customerId", required = false) Integer customerId,

			@RequestParam(value = "cargoId", required = false) Integer cargoId,

			Model model) {

		Shipment shipment = new Shipment();

		shipment.setCustomerId(customerId);
		shipment.setCargoId(cargoId);

		model.addAttribute("shipment", shipment);

		// Always load customers
		model.addAttribute("customerList", customerService.getAllCustomers());

		// Load cargo only after customer is selected
		if (customerId != null) {

			model.addAttribute("cargoList", cargoService.getCargoByCustomerId(customerId));

		} else {

			model.addAttribute("cargoList", new ArrayList<Cargo>());
		}

		// Load warehouse only after cargo is selected
		if (cargoId != null) {

			Warehouse warehouse = warehouseService.getByCargoId(cargoId);

			model.addAttribute("warehouse", warehouse);

		} else {

			model.addAttribute("warehouse", null);
		}

		// Always load available vehicles
		model.addAttribute("vehicleList", vehicleService.getAvailableVehicles());

		return "admin/shipment-form";
	}

	// Create shipment
	@PostMapping("/add")
	public String createShipment(@ModelAttribute("shipment") Shipment shipment, Model model) {

		try {

			shipmentService.createShipment(shipment);

			return "redirect:/admin/shipment";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException|DuplicateResourceException| IllegalArgumentException | IllegalStateException e) {

			model.addAttribute("error", e.getMessage());

			// Reload data required by the form
			model.addAttribute("customerList", customerService.getAllCustomers());

			if (shipment.getCustomerId() != null) {

				model.addAttribute("cargoList", cargoService.getCargoByCustomerId(shipment.getCustomerId()));

			} else {

				model.addAttribute("cargoList", new ArrayList<Cargo>());
			}

			if (shipment.getCargoId() != null) {

				model.addAttribute("warehouse", warehouseService.getByCargoId(shipment.getCargoId()));

			} else {

				model.addAttribute("warehouse", null);
			}

			model.addAttribute("vehicleList", vehicleService.getAvailableVehicles());

			return "admin/shipment-form";
		}
	}

	@GetMapping("/cargo")
	@ResponseBody
	public List<Cargo> getCustomerCargo(@RequestParam("customerId") Integer customerId) {

		return cargoService.getCargoByCustomerId(customerId);
	}

	@GetMapping("/warehouse")
	@ResponseBody
	public Warehouse getCargoWarehouse(@RequestParam("cargoId") Integer cargoId) {

		return warehouseService.getByCargoId(cargoId);
	}
}