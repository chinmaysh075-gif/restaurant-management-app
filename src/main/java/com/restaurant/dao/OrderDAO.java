package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.Order;

public interface OrderDAO {

    boolean placeOrder(Order order);

    Order getOrderById(int orderId);

    List<Order> getOrdersByUserId(int userId);

    boolean updateOrderStatus(int orderId, String status);
}