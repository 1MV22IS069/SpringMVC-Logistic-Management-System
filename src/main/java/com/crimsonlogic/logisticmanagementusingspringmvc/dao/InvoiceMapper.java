package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Invoice;

import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface InvoiceMapper {

    void insertInvoice(Invoice invoice);

    Invoice findById(@Param("invoiceId") Integer invoiceId);

    Invoice findByShipmentId(@Param("shipmentId") Integer shipmentId);

    List<Invoice> findByCustomerId(@Param("customerId") Integer customerId);

    List<Invoice> findAll();
}