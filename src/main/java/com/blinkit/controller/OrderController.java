package com.blinkit.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.blinkit.entity.BlinkitOrder;
import com.blinkit.service.OrderService;

@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;

    @GetMapping({"/", "/place-order"})
    public String showOrderPage(Model model) {
        model.addAttribute("order", new BlinkitOrder());
        return "place-order";
    }

    @PostMapping("/place-order")
    public String submitOrder(@ModelAttribute("order") BlinkitOrder order, Model model) {
        try {
            String orderId = orderService.placeQuickOrder(order);
            model.addAttribute("orderId", orderId);
            model.addAttribute("order", order);
            return "order-success";
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            return "place-order";
        }
    }

    @GetMapping("/track-order")
    public String showTrackPage() {
        return "track-order";
    }

    @PostMapping("/track-order")
    public String trackOrder(@RequestParam("orderId") String orderId, Model model) {
        BlinkitOrder found = orderService.trackOrder(orderId);
        if (found != null) {
            model.addAttribute("order", found);
        } else {
            model.addAttribute("notFoundMessage", "Order ID not found. Check your BLK ID and try again.");
        }
        return "track-order";
    }
}