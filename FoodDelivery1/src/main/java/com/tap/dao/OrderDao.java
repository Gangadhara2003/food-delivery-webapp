package com.tap.dao;

import com.tap.model.Order;
import com.tap.model.OrderItem;
import java.util.List;

public interface OrderDao {
    void addOrder(Order order);
    List<Order> getOrdersByRestaurantId(int restaurantId);
    void updateOrderStatus(int orderId, String status);
    List<Order> getOrdersByUserId(int userId);
    List<OrderItem> getOrderItemsByOrderId(int orderId); // NEW METHOD
}