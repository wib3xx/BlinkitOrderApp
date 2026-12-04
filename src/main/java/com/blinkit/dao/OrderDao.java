package com.blinkit.dao;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import com.blinkit.entity.BlinkitOrder;

@Repository
public class OrderDao {

    @Autowired
    private SessionFactory sessionFactory;

    public void saveOrder(BlinkitOrder order) {
        sessionFactory.getCurrentSession().save(order);
    }

    public BlinkitOrder getOrderById(String orderId) {
        return sessionFactory.getCurrentSession().get(BlinkitOrder.class, orderId);
    }
}