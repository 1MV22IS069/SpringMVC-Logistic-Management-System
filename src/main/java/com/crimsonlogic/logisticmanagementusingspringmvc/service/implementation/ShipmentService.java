package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CargoMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.validation.ShipmentValidator;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CustomerMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.DriverMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.PaymentMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.ShipmentMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.VehicleMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.WarehouseMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.DriverStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.PaymentStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.ShipmentStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.VehicleStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Cargo;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Vehicle;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IInvoiceService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IShipmentService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Service
public class ShipmentService implements IShipmentService {

	private final ShipmentMapper shipmentMapper;
	private final CustomerMapper customerMapper;
	private final CargoMapper cargoMapper;
	private final WarehouseMapper warehouseMapper;
	private final VehicleMapper vehicleMapper;
	private final DriverMapper driverMapper;
	private final PaymentMapper paymentMapper;
	private final IInvoiceService iInvoiceService;

	public ShipmentService(ShipmentMapper shipmentMapper, CustomerMapper customerMapper, CargoMapper cargoMapper,
			WarehouseMapper warehouseMapper, VehicleMapper vehicleMapper, DriverMapper driverMapper,
			PaymentMapper paymentMapper, IInvoiceService iInvoiceService) {

		this.shipmentMapper = shipmentMapper;
		this.customerMapper = customerMapper;
		this.cargoMapper = cargoMapper;
		this.warehouseMapper = warehouseMapper;
		this.vehicleMapper = vehicleMapper;
		this.driverMapper = driverMapper;
		this.paymentMapper = paymentMapper;
		this.iInvoiceService = iInvoiceService;
	}

	@Override
	@Transactional
	public void createShipment(Shipment shipment) {

		if (shipment == null) {
			throw new ValidationException("Shipment cannot be null");
		}

		ShipmentValidator.validateRequiredFields(shipment);

		// prevent duplicate shipment creation
		Shipment existingShipment = shipmentMapper.findByCargoId(shipment.getCargoId());

		if (existingShipment != null) {
			throw new BusinessException("A shipment already exists for cargo ID: " + shipment.getCargoId());
		}

		Customer customer = customerMapper.findById(shipment.getCustomerId());

		if (customer == null) {
			throw new ResourceNotFoundException("Customer not found with ID: " + shipment.getCustomerId());
		}

		if (!"ACTIVE".equalsIgnoreCase(customer.getStatus())) {
			throw new BusinessException("Customer is not active");
		}

		Cargo cargo = cargoMapper.findById(shipment.getCargoId());

		if (cargo == null) {
			throw new ResourceNotFoundException("Cargo not found with ID: " + shipment.getCargoId());
		}

		if (!Boolean.TRUE.equals(cargo.getActive())) {
			throw new BusinessException("Cargo is inactive");
		}

		if (!shipment.getCustomerId().equals(cargo.getCustomerId())) {
			throw new BusinessException("Cargo does not belong to the selected customer");
		}

		Warehouse warehouse = warehouseMapper.findById(shipment.getWarehouseId());

		if (warehouse == null) {
			throw new ResourceNotFoundException("Warehouse not found with ID: " + shipment.getWarehouseId());
		}

		if (!Boolean.TRUE.equals(warehouse.getActive())) {
			throw new BusinessException("Warehouse record is inactive");
		}

		if (!shipment.getCargoId().equals(warehouse.getCargoId())) {
			throw new BusinessException("Selected warehouse does not contain this cargo");
		}

		Vehicle vehicle = vehicleMapper.findById(shipment.getVehicleId());

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + shipment.getVehicleId());
		}

		if (!Boolean.TRUE.equals(vehicle.getActive())) {
			throw new BusinessException("Vehicle is inactive");
		}

		if (vehicle.getDriverId() == null) {
			throw new BusinessException("Selected vehicle does not have an assigned driver");
		}

		shipment.setDriverId(vehicle.getDriverId());

		Driver driver = driverMapper.findById(vehicle.getDriverId());

		if (driver == null) {
			throw new ResourceNotFoundException("Driver not found with ID: " + vehicle.getDriverId());
		}

		if (!Boolean.TRUE.equals(driver.getActive())) {
			throw new BusinessException("Driver assigned to vehicle is inactive");
		}

		if (driver.getStatus() == null
				|| !(DriverStatus.ACTIVE.equals(driver.getStatus()) || DriverStatus.ASSIGNED.equals(driver.getStatus())
						|| DriverStatus.AVAILABLE.equals(driver.getStatus()))) {

			throw new BusinessException("Driver is not available for shipment");
		}

		ShipmentValidator.validateVehicleAvailability(vehicle);

		// Copy cargo details into shipment
		shipment.setCustomerId(cargo.getCustomerId());
		shipment.setSource(cargo.getSource());
		shipment.setDestination(cargo.getDestination());
		shipment.setWeight(cargo.getWeight());
		shipment.setQuantity(cargo.getQuantity());

		ShipmentValidator.validateCargoDetails(cargo);

		ShipmentValidator.validateVehicleCapacity(cargo, vehicle);

		// Shipment code generation - unchanged
		shipment.setShipmentCode("SHP_" + UUID.randomUUID());

		BigDecimal ratePerKg = new BigDecimal("200.00");

		BigDecimal shippingCost = cargo.getWeight().multiply(ratePerKg);

		shipment.setShippingCost(shippingCost);

		shipment.setStatus(ShipmentStatus.PAYMENT_PENDING);
		shipment.setActive(true);

		shipmentMapper.insertShipment(shipment);

		createPaymentForShipment(shipment.getShipmentId());
	}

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
			throw new BusinessException("Payment already exists for this shipment");
		}

		if (shipment.getShippingCost() == null || shipment.getShippingCost().signum() <= 0) {

			throw new BusinessException("Shipment does not have a valid shipping cost");
		}

		Payment payment = new Payment();

		// Payment code generation - unchanged
		payment.setPaymentCode("PAY_" + UUID.randomUUID());

		payment.setShipmentId(shipment.getShipmentId());
		payment.setCustomerId(shipment.getCustomerId());
		payment.setAmount(shipment.getShippingCost());
		payment.setStatus(PaymentStatus.PENDING);
		payment.setActive(true);

		paymentMapper.insertPayment(payment);
	}

	@Override
	public Shipment getById(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		return shipment;
	}

	@Override
	public Shipment getByCode(String shipmentCode) {

		if (shipmentCode == null || shipmentCode.trim().isEmpty()) {
			throw new ValidationException("Shipment code is required");
		}

		Shipment shipment = shipmentMapper.findByCode(shipmentCode);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with code: " + shipmentCode);
		}

		return shipment;
	}

	@Override
	public List<Shipment> getAll() {
		return shipmentMapper.findAll();
	}

	@Override
	public List<Shipment> getByCustomerId(Integer customerId) {

		if (customerId == null) {
			throw new ValidationException("Customer ID is required");
		}

		return shipmentMapper.findByCustomerId(customerId);
	}

	@Override
	public List<Shipment> getByDriverId(Integer driverId) {

		if (driverId == null) {
			throw new ValidationException("Driver ID is required");
		}

		return shipmentMapper.findByDriverId(driverId);
	}

	@Override
	@Transactional
	public void updateStatus(Integer shipmentId, String status) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		if (status == null || status.trim().isEmpty()) {
			throw new ValidationException("Shipment status is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		shipmentMapper.updateStatus(shipmentId, status);
	}

	@Override
	public List<Shipment> getDriverShipments(String username) {

		if (username == null || username.trim().isEmpty()) {
			throw new ValidationException("Username is required");
		}

		Driver driver = driverMapper.findByUsername(username);

		if (driver == null) {
			throw new ResourceNotFoundException("Driver not found for username: " + username);
		}

		return shipmentMapper.findByDriverId(driver.getDriverId());
	}

	@Override
	@Transactional
	public void confirmShipment(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		if (!ShipmentStatus.PAYMENT_PAID.equals(shipment.getStatus())) {
			throw new BusinessException("Only paid shipments can be confirmed");
		}

		if (shipment.getVehicleId() == null) {
			throw new BusinessException("Shipment has no vehicle assigned");
		}

		Vehicle vehicle = vehicleMapper.findById(shipment.getVehicleId());

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + shipment.getVehicleId());
		}

		if (!Boolean.TRUE.equals(vehicle.getActive())) {
			throw new BusinessException("Vehicle is inactive");
		}

		if (vehicle.getDriverId() == null) {
			throw new BusinessException("Vehicle has no assigned driver");
		}

		if (!VehicleStatus.AVAILABLE.equals(vehicle.getStatus())) {
			throw new BusinessException("Vehicle is not available for assignment");
		}

		shipmentMapper.updateStatus(shipmentId, ShipmentStatus.CONFIRMED.name());

		vehicleMapper.updateStatus(vehicle.getVehicleId(), VehicleStatus.ASSIGNED.name());

		driverMapper.updateStatus(vehicle.getDriverId(), DriverStatus.ASSIGNED.name());
	}

	@Override
	@Transactional
	public void pickupShipment(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		if (!ShipmentStatus.CONFIRMED.equals(shipment.getStatus())) {
			throw new BusinessException("Only confirmed shipments can be picked up");
		}

		if (shipment.getCargoId() == null) {
			throw new BusinessException("Shipment has no cargo");
		}

		if (shipment.getWarehouseId() == null) {
			throw new BusinessException("Shipment has no warehouse");
		}

		if (shipment.getVehicleId() == null) {
			throw new BusinessException("Shipment has no vehicle");
		}

		Cargo cargo = cargoMapper.findById(shipment.getCargoId());

		if (cargo == null) {
			throw new ResourceNotFoundException("Cargo not found with ID: " + shipment.getCargoId());
		}

		Warehouse warehouse = warehouseMapper.findById(shipment.getWarehouseId());

		if (warehouse == null) {
			throw new ResourceNotFoundException("Warehouse not found with ID: " + shipment.getWarehouseId());
		}

		Vehicle vehicle = vehicleMapper.findById(shipment.getVehicleId());

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + shipment.getVehicleId());
		}

		if (!VehicleStatus.ASSIGNED.equals(vehicle.getStatus())) {
			throw new BusinessException("Vehicle is not assigned to this shipment");
		}

		cargoMapper.updateStatus(cargo.getCargoId(), "IN_TRANSIT");

		warehouseMapper.updateStatus(warehouse.getWarehouseId(), "RELEASED");

		vehicleMapper.updateStatus(vehicle.getVehicleId(), VehicleStatus.IN_SERVICE.name());

		shipmentMapper.updateStatus(shipmentId, ShipmentStatus.IN_TRANSIT.name());

		driverMapper.updateStatus(vehicle.getDriverId(), DriverStatus.ON_TRIP.name());
	}

	@Override
	@Transactional
	public void deliverShipment(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		if (!ShipmentStatus.IN_TRANSIT.equals(shipment.getStatus())) {
			throw new BusinessException("Only in-transit shipments can be delivered");
		}

		if (shipment.getCargoId() == null) {
			throw new BusinessException("Shipment has no cargo");
		}

		if (shipment.getVehicleId() == null) {
			throw new BusinessException("Shipment has no vehicle");
		}

		Cargo cargo = cargoMapper.findById(shipment.getCargoId());

		if (cargo == null) {
			throw new ResourceNotFoundException("Cargo not found with ID: " + shipment.getCargoId());
		}

		Vehicle vehicle = vehicleMapper.findById(shipment.getVehicleId());

		if (vehicle == null) {
			throw new ResourceNotFoundException("Vehicle not found with ID: " + shipment.getVehicleId());
		}

		if (!VehicleStatus.IN_SERVICE.equals(vehicle.getStatus())) {
			throw new BusinessException("Vehicle is not currently in service");
		}

		cargoMapper.updateStatus(cargo.getCargoId(), "DELIVERED");

		vehicleMapper.updateStatus(vehicle.getVehicleId(), VehicleStatus.AVAILABLE.name());

		shipmentMapper.updateStatus(shipmentId, ShipmentStatus.DELIVERED.name());

		driverMapper.updateStatus(vehicle.getDriverId(), DriverStatus.ACTIVE.name());

		iInvoiceService.createInvoiceForShipment(shipmentId);
	}
}