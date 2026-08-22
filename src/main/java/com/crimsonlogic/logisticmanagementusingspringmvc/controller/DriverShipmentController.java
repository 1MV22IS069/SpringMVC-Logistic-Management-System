package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IShipmentService;

import java.security.Principal;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/driver/shipment")
public class DriverShipmentController {

	private final IShipmentService shipmentService;

	public DriverShipmentController(IShipmentService shipmentService) {

		this.shipmentService = shipmentService;
	}

	/*
	 * Driver's shipment list
	 */
	@GetMapping
	public String shipmentList(Principal principal, Model model) {

		try {

			String username = principal.getName();

			List<Shipment> shipmentList = shipmentService.getDriverShipments(username);

			model.addAttribute("shipmentList", shipmentList);

			return "driver/shipment-list";

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException| DuplicateResourceException| IllegalArgumentException e) {

			model.addAttribute("error", e.getMessage());

			return "driver/shipment-list";
		}
	}

	/*
	 * Driver picks up cargo
	 */
	@PostMapping("/pickup")
	public String pickupShipment(@RequestParam Integer shipmentId, Principal principal,
			RedirectAttributes redirectAttributes) {

		try {

			/*
			 * Verify that the shipment belongs to the logged-in driver.
			 */
			verifyDriverShipment(shipmentId, principal);

			/*
			 * Business logic:
			 *
			 * Shipment -> IN_TRANSIT Cargo -> IN_TRANSIT Warehouse -> RELEASED Vehicle ->
			 * IN_SERVICE
			 */
			shipmentService.pickupShipment(shipmentId);

			redirectAttributes.addFlashAttribute("success", "Cargo picked up successfully.");

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException| IllegalArgumentException | IllegalStateException e) {

			redirectAttributes.addFlashAttribute("error", e.getMessage());
		}

		return "redirect:/driver/shipment";
	}

	/*
	 * Driver delivers cargo
	 */
	@PostMapping("/deliver")
	public String deliverShipment(@RequestParam Integer shipmentId, Principal principal,
			RedirectAttributes redirectAttributes) {

		try {

			/*
			 * Verify that the shipment belongs to the logged-in driver.
			 */
			verifyDriverShipment(shipmentId, principal);

			/*
			 * Business logic:
			 *
			 * Shipment -> DELIVERED Cargo -> DELIVERED Vehicle -> AVAILABLE
			 */
			shipmentService.deliverShipment(shipmentId);

			redirectAttributes.addFlashAttribute("success", "Shipment delivered successfully.");

		} catch (ValidationException |
                ResourceNotFoundException |
                BusinessException| IllegalArgumentException | IllegalStateException e) {

			redirectAttributes.addFlashAttribute("error", e.getMessage());
		}

		return "redirect:/driver/shipment";
	}

	/*
	 * Verify that the shipment belongs to the currently logged-in driver.
	 */
	private void verifyDriverShipment(Integer shipmentId, Principal principal) {

		List<Shipment> shipmentList = shipmentService.getDriverShipments(principal.getName());

		boolean assignedToDriver = shipmentList.stream()
				.anyMatch(shipment -> shipment.getShipmentId().equals(shipmentId));

		if (!assignedToDriver) {

			throw new IllegalStateException("You are not authorized to operate this shipment");
		}
	}
}