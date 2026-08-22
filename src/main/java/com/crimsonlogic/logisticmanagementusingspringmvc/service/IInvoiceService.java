package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Invoice;

import java.util.List;

public interface IInvoiceService {

    void createInvoiceForShipment(Integer shipmentId);

    Invoice getById(Integer invoiceId);

    Invoice getByShipmentId(Integer shipmentId);

    List<Invoice> getCustomerInvoices(String username);

    List<Invoice> getAllInvoices();

    byte[] generateInvoicePdf(Integer invoiceId, String username);
}