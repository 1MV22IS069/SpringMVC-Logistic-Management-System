package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.BusinessException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ResourceNotFoundException;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Payment;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IPaymentService;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/payment")
public class AdminPaymentController {

    private final IPaymentService paymentService;

    public AdminPaymentController(IPaymentService paymentService) {
        this.paymentService = paymentService;
    }

    // All payments
    @GetMapping
    public String paymentList(Model model) {

        List<Payment> paymentList =
                paymentService.getAllPayments();

        model.addAttribute("paymentList", paymentList);

        return "admin/payment-list";
    }

    // Verify payment
    @PostMapping("/verify")
    public String verifyPayment(
            @RequestParam Integer paymentId,
            Model model) {

        try {

            paymentService.verifyPayment(paymentId);

            return "redirect:/admin/payment";

        } catch (ValidationException |
                ResourceNotFoundException |
                BusinessException| DuplicateResourceException | IllegalArgumentException |
                 IllegalStateException e) {

            model.addAttribute("error", e.getMessage());

            model.addAttribute(
                    "paymentList",
                    paymentService.getAllPayments()
            );

            return "admin/payment-list";
        }
    }
}