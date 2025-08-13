<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Order order = (Order) request.getAttribute("order");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed! - FoodieFinds</title>
    <link rel="stylesheet" href="styleConfirmation.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="confirmation-container">
        <div class="confirmation-box">
            <div class="success-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>
            </div>
            <h1>Thank You For Your Order!</h1>
            <p>Your order #<%= order.getOrderId() %> has been placed successfully.</p>
            
            <!-- NEW: Order Items Summary -->
            <div class="order-summary-items">
                <h4>Order Summary:</h4>
                <ul>
                    <% for(OrderItem item : order.getItems()) { %>
                        <li><%= item.getName() %> (x<%= item.getQuantity() %>)</li>
                    <% } %>
                </ul>
            </div>
            
            <div class="button-group">
                <a href="restaurants" class="btn-secondary">Order More Food</a>
                <a href="order-history" class="btn-primary">View Order History</a>
            </div>
        </div>
    </div>
</body>
</html>
