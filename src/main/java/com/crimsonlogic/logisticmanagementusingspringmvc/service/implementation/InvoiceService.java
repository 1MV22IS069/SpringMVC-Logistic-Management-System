package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CustomerMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.InvoiceMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.dao.ShipmentMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Invoice;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Shipment;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IInvoiceService;

import org.openpdf.text.Document;
import org.openpdf.text.DocumentException;
import org.openpdf.text.Paragraph;
import org.openpdf.text.Phrase;
import org.openpdf.text.pdf.PdfPTable;
import org.openpdf.text.pdf.PdfWriter;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.ByteArrayOutputStream;
import java.util.List;
import java.util.UUID;

@Service
public class InvoiceService implements IInvoiceService {

	private final InvoiceMapper invoiceMapper;
	private final ShipmentMapper shipmentMapper;
	private final CustomerMapper customerMapper;

	public InvoiceService(InvoiceMapper invoiceMapper, ShipmentMapper shipmentMapper, CustomerMapper customerMapper) {

		this.invoiceMapper = invoiceMapper;
		this.shipmentMapper = shipmentMapper;
		this.customerMapper = customerMapper;
	}

	@Override
	@Transactional
	public void createInvoiceForShipment(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Shipment shipment = shipmentMapper.findById(shipmentId);

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + shipmentId);
		}

		/*
		 * Do not create duplicate invoice.
		 */
		Invoice existingInvoice = invoiceMapper.findByShipmentId(shipmentId);

		if (existingInvoice != null) {
			return;
		}

		/*
		 * Invoice should only be generated after shipment is delivered.
		 */
		if (shipment.getStatus() == null || !"DELIVERED".equals(shipment.getStatus().name())) {

			throw new BusinessException("Invoice can only be generated for delivered shipment");
		}

		if (shipment.getShippingCost() == null || shipment.getShippingCost().signum() <= 0) {

			throw new BusinessException("Shipment does not have a valid shipping cost");
		}

		Invoice invoice = new Invoice();

		/*
		 * Code generation unchanged.
		 */
		invoice.setInvoiceNumber("INV_" + UUID.randomUUID());

		invoice.setShipmentId(shipment.getShipmentId());

		invoice.setCustomerId(shipment.getCustomerId());

		invoice.setAmount(shipment.getShippingCost());

		invoice.setActive(true);

		invoiceMapper.insertInvoice(invoice);
	}

	@Override
	public Invoice getById(Integer invoiceId) {

		if (invoiceId == null) {
			throw new ValidationException("Invoice ID is required");
		}

		Invoice invoice = invoiceMapper.findById(invoiceId);

		if (invoice == null) {
			throw new ResourceNotFoundException("Invoice not found with ID: " + invoiceId);
		}

		return invoice;
	}

	@Override
	public Invoice getByShipmentId(Integer shipmentId) {

		if (shipmentId == null) {
			throw new ValidationException("Shipment ID is required");
		}

		Invoice invoice = invoiceMapper.findByShipmentId(shipmentId);

		if (invoice == null) {
			throw new ResourceNotFoundException("Invoice not found for shipment ID: " + shipmentId);
		}

		return invoice;
	}

	@Override
	public List<Invoice> getCustomerInvoices(String username) {

		if (username == null || username.trim().isEmpty()) {
			throw new ValidationException("Username is required");
		}

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new ResourceNotFoundException("Customer not found for username: " + username);
		}

		return invoiceMapper.findByCustomerId(customer.getCustomerId());
	}

	@Override
	public List<Invoice> getAllInvoices() {

		return invoiceMapper.findAll();
	}

	@Override
	public byte[] generateInvoicePdf(Integer invoiceId, String username) {

		if (invoiceId == null) {
			throw new ValidationException("Invoice ID is required");
		}

		if (username == null || username.trim().isEmpty()) {
			throw new ValidationException("Username is required");
		}

		Invoice invoice = invoiceMapper.findById(invoiceId);

		if (invoice == null) {
			throw new ResourceNotFoundException("Invoice not found with ID: " + invoiceId);
		}

		Customer customer = customerMapper.findByUsername(username);

		if (customer == null) {
			throw new ResourceNotFoundException("Customer not found for username: " + username);
		}

		/*
		 * Security: Customer can download only his own invoice.
		 */
		if (!customer.getCustomerId().equals(invoice.getCustomerId())) {

			throw new BusinessException("You are not authorized to download this invoice");
		}

		Shipment shipment = shipmentMapper.findById(invoice.getShipmentId());

		if (shipment == null) {
			throw new ResourceNotFoundException("Shipment not found with ID: " + invoice.getShipmentId());
		}

		try {

			ByteArrayOutputStream outputStream = new ByteArrayOutputStream();

			Document document = new Document();

			PdfWriter.getInstance(document, outputStream);

			document.open();

			document.add(new Paragraph("LOGISTICS MANAGEMENT"));

			document.add(new Paragraph("INVOICE"));

			document.add(new Paragraph(" "));

			document.add(new Paragraph("Invoice Number: " + invoice.getInvoiceNumber()));

			document.add(new Paragraph("Invoice Date: " + invoice.getInvoiceDate()));

			document.add(new Paragraph("Customer: " + customer.getFullName()));

			document.add(new Paragraph("Email: " + customer.getEmail()));

			document.add(new Paragraph(" "));

			PdfPTable table = new PdfPTable(2);

			table.addCell(new Phrase("Shipment"));

			table.addCell(new Phrase(shipment.getShipmentCode()));

			table.addCell(new Phrase("Source"));

			table.addCell(new Phrase(shipment.getSource()));

			table.addCell(new Phrase("Destination"));

			table.addCell(new Phrase(shipment.getDestination()));

			table.addCell(new Phrase("Weight"));

			table.addCell(new Phrase(String.valueOf(shipment.getWeight())));

			table.addCell(new Phrase("Quantity"));

			table.addCell(new Phrase(String.valueOf(shipment.getQuantity())));

			table.addCell(new Phrase("Amount"));

			table.addCell(new Phrase(invoice.getAmount().toString()));

			document.add(table);

			document.add(new Paragraph(" "));

			document.add(new Paragraph("Total Amount: " + invoice.getAmount()));

			document.add(new Paragraph(" "));

			document.add(new Paragraph("Shipment Status: " + shipment.getStatus()));

			document.add(new Paragraph(" "));

			document.add(new Paragraph("Thank you for using our logistics service."));

			document.close();

			return outputStream.toByteArray();

		} catch (DocumentException e) {

			throw new BusinessException("Unable to generate invoice PDF");
		}
	}
}