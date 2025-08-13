<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy 'at' hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - FoodieFinds</title>
    <link rel="stylesheet" href="styleDashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <header class="dashboard-header">
        <div class="header-content">
            <a href="restaurantDashboard.jsp" class="logo">FoodieFinds</a>
            <nav class="header-nav">
                <span class="nav-item">Welcome, <%= user.getName().split(" ")[0] %></span>
                <a href="logout" class="nav-item logout-link">Logout</a>
            </nav>
        </div>
    </header>
    <main class="main-content">
        <div class="content-header">
            <h1>Manage Customer Orders</h1>
        </div>
        <div class="items-list-card">
            <h2>Incoming Orders</h2>
            <% if (orders != null && !orders.isEmpty()) { %>
                <table>
                    <thead><tr><th>Order ID</th><th>Customer</th><th>Date</th><th>Total</th><th>Status</th><th>Update</th></tr></thead>
                    <tbody>
                        <% for (Order order : orders) { %>
                            <tr>
                                <td>#<%= order.getOrderId() %></td>
                                <td><%= order.getCustomerName() %></td>
                                <td><%= dateFormat.format(order.getOrderDate()) %></td>
                                <td>₹<%= String.format("%.2f", order.getTotalAmount()) %></td>
                                <td><span class="status-badge status-<%= order.getStatus().toLowerCase() %>"><%= order.getStatus() %></span></td>
                                <td>
                                    <form action="order-management" method="post" class="status-form"><input type="hidden" name="orderId" value="<%= order.getOrderId() %>"><select name="status"><option value="Pending">Pending</option><option value="Preparing">Preparing</option><option value="Dispatched">Dispatched</option><option value="Delivered">Delivered</option><option value="Cancelled">Cancelled</option></select><button type="submit" class="btn-primary">Update</button></form>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %><p>You have no orders yet.</p><% } %>
        </div>
    </main>
</body>
</html>
