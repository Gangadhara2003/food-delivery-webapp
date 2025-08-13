package com.tap.dao;

import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDaoImpl implements OrderDao {

    @Override
    public void addOrder(Order order) {
        String orderSQL = "INSERT INTO orders (userId, restaurantId, totalAmount, status) VALUES (?, ?, ?, ?)";
        String orderItemSQL = "INSERT INTO order_items (orderId, menuItemId, quantity, price) VALUES (?, ?, ?, ?)";
        Connection connection = null;
        try {
            connection = DBUtil.getConnection();
            connection.setAutoCommit(false);

            try (PreparedStatement psOrder = connection.prepareStatement(orderSQL, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, order.getUserId());
                psOrder.setInt(2, order.getRestaurantId());
                psOrder.setDouble(3, order.getTotalAmount());
                psOrder.setString(4, order.getStatus());
                psOrder.executeUpdate();
                try (ResultSet generatedKeys = psOrder.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        order.setOrderId(generatedKeys.getInt(1));
                    } else {
                        throw new SQLException("Creating order failed, no ID obtained.");
                    }
                }
            }

            try (PreparedStatement psOrderItem = connection.prepareStatement(orderItemSQL)) {
                for (OrderItem item : order.getItems()) {
                    psOrderItem.setInt(1, order.getOrderId());
                    psOrderItem.setInt(2, item.getMenuItemId());
                    psOrderItem.setInt(3, item.getQuantity());
                    psOrderItem.setDouble(4, item.getPrice());
                    psOrderItem.addBatch();
                }
                psOrderItem.executeBatch();
            }
            connection.commit();
        } catch (SQLException e) {
            e.printStackTrace();
            if (connection != null) { try { connection.rollback(); } catch (SQLException ex) { ex.printStackTrace(); } }
        } finally {
            if (connection != null) { try { connection.setAutoCommit(true); connection.close(); } catch (SQLException e) { e.printStackTrace(); } }
        }
    }

    @Override
    public List<Order> getOrdersByRestaurantId(int restaurantId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name as customerName FROM orders o JOIN users u ON o.userId = u.userId WHERE o.restaurantId = ? ORDER BY o.orderDate DESC";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, restaurantId);
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("orderId"));
                order.setOrderDate(rs.getTimestamp("orderDate"));
                order.setTotalAmount(rs.getDouble("totalAmount"));
                order.setStatus(rs.getString("status"));
                order.setCustomerName(rs.getString("customerName"));
                order.setItems(getOrderItemsByOrderId(order.getOrderId())); // Fetch and set items
                orders.add(order);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return orders;
    }

    @Override
    public void updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE orderId = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setString(1, status);
            preparedStatement.setInt(2, orderId);
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name as restaurantName FROM orders o JOIN restaurants r ON o.restaurantId = r.restaurantId WHERE o.userId = ? ORDER BY o.orderDate DESC";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, userId);
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("orderId"));
                order.setOrderDate(rs.getTimestamp("orderDate"));
                order.setTotalAmount(rs.getDouble("totalAmount"));
                order.setStatus(rs.getString("status"));
                order.setRestaurantName(rs.getString("restaurantName"));
                order.setItems(getOrderItemsByOrderId(order.getOrderId())); // Fetch and set items
                orders.add(order);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return orders;
    }

    @Override
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {
        List<OrderItem> orderItems = new ArrayList<>();
        String sql = "SELECT oi.*, mi.name FROM order_items oi JOIN menu_items mi ON oi.menuItemId = mi.menuItemId WHERE oi.orderId = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, orderId);
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setName(rs.getString("name"));
                item.setQuantity(rs.getInt("quantity"));
                orderItems.add(item);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return orderItems;
    }
}
