<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy 'at' hh:mm a");
    
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Order History - FoodieFinds</title>
    <link rel="stylesheet" href="styleDashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <!--  <header class="dashboard-header">
        <div class="header-content">
            <a href="restaurants" class="logo">FoodieFinds</a>
            <nav class="header-nav">
                <a href="user-profile" class="nav-item">Welcome, <%= user.getName().split(" ")[0] %></a>
                <a href="logout" class="nav-item logout-link">Logout</a>
            </nav>
        </div>
    </header>-->

    <main class="main-content">
        <div class="content-header">
            <h1>My Order History</h1>
            <p>Here are the details of your past orders.</p>
        </div>
        
        <div class="order-history-container">
            <% if (orders != null && !orders.isEmpty()) { %>
                <% for (Order order : orders) { %>
                    <div class="order-history-card">
                        <div class="order-history-header">
                            <div>
                                <h4><%= order.getRestaurantName() %></h4>
                                <span>Order #<%= order.getOrderId() %> | <%= dateFormat.format(order.getOrderDate()) %></span>
                            </div>
                            <div class="header-right">
                                <span class="status-badge status-<%= order.getStatus().toLowerCase() %>"><%= order.getStatus() %></span>
                                <span class="order-total">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                            </div>
                        </div>
                        <div class="order-history-items">
                            <ul>
                                <% for (OrderItem item : order.getItems()) { %>
                                    <li><%= item.getName() %> <span>(x<%= item.getQuantity() %>)</span></li>
                                <% } %>
                            </ul>
                        </div>
                    </div>
                <% } %>
            <% } else { %>
                <div class="items-list-card">
                    <p>You have not placed any orders yet.</p>
                </div>
            <% } %>
        </div>
    </main>
</body>
</html>