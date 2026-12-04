package com.blinkit.service;

import java.time.LocalDate;
import java.util.concurrent.ThreadLocalRandom;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.blinkit.dao.OrderDao;
import com.blinkit.entity.BlinkitOrder;

@Service
public class OrderService {

    @Autowired
    private OrderDao orderDao;

    @Transactional
    public String placeQuickOrder(BlinkitOrder order) {
        if (order.getCustomerName() == null || order.getCustomerName().trim().isEmpty()) {
            throw new IllegalArgumentException("Please enter your name.");
        }
        if (order.getMobileNumber() == null || !order.getMobileNumber().matches("\\d{10}")) {
            throw new IllegalArgumentException("Enter a valid 10-digit mobile number.");
        }
        if (order.getItemName() == null || order.getItemName().trim().isEmpty()) {
            throw new IllegalArgumentException("Please select or type an item.");
        }
        if (order.getQuantity() <= 0) {
            throw new IllegalArgumentException("Quantity must be at least 1.");
        }
        if (order.getDeliveryAddress() == null || order.getDeliveryAddress().trim().isEmpty()) {
            throw new IllegalArgumentException("Delivery address is required for 10-min drop.");
        }

        String generatedId = "BLK" + ThreadLocalRandom.current().nextInt(1000, 9999);
        order.setOrderId(generatedId);
        order.setOrderDate(LocalDate.now());
        order.setOrderStatus("PLACED");

        orderDao.saveOrder(order);
        return generatedId;
    }
    
    @Transactional(readOnly = true)
    public BlinkitOrder trackOrder(String orderId) {
        if (orderId == null || orderId.trim().isEmpty()) {
            return null;
        }
        return orderDao.getOrderById(orderId.trim().toUpperCase());
    }
}