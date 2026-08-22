package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Invoice;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IInvoiceService;

import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/customer/invoice")
public class InvoiceController {

	private final IInvoiceService invoiceService;

	public InvoiceController(IInvoiceService invoiceService) {

		this.invoiceService = invoiceService;
	}

	@GetMapping
	public String invoiceList(Authentication authentication, Model model) {

		String username = authentication.getName();

		List<Invoice> invoiceList = invoiceService.getCustomerInvoices(username);

		model.addAttribute("invoiceList", invoiceList);

		return "customer/invoice-list";
	}

	@GetMapping("/{invoiceId}/download")
	public ResponseEntity<byte[]> downloadInvoice(@PathVariable Integer invoiceId, Authentication authentication) {

		String username = authentication.getName();

		byte[] pdf = invoiceService.generateInvoicePdf(invoiceId, username);

		HttpHeaders headers = new HttpHeaders();

		headers.setContentType(MediaType.APPLICATION_PDF);

		headers.setContentDisposition(
				ContentDisposition.attachment().filename("invoice-" + invoiceId + ".pdf").build());

		return ResponseEntity.ok().headers(headers).body(pdf);
	}
}