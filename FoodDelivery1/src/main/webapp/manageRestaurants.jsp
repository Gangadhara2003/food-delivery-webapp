<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User adminUser = (User) session.getAttribute("user");
    if (adminUser == null || !"Admin".equals(adminUser.getRole())) {
        response.sendRedirect("login.jsp?role=Admin");
        return;
    }
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Restaurants - Admin Panel</title>
    <link rel="stylesheet" href="styleDashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <header class="dashboard-header">
        <div class="header-content">
            <a href="adminDashboard.jsp" class="logo">FoodieFinds</a>
            <nav class="header-nav">
                <span class="nav-item">Welcome, <%= adminUser.getName().split(" ")[0] %></span>
                <a href="logout" class="nav-item logout-link">Logout</a>
            </nav>
        </div>
    </header>
    <main class="main-content">
        <div class="content-header">
            <h1>Restaurant Management</h1>
            <p>View and manage all restaurant listings on the platform.</p>
        </div>
        <div class="items-list-card">
            <h2>All Restaurants</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Restaurant Name</th>
                        <th>Owner Name</th>
                        <th>Cuisine</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (restaurants != null && !restaurants.isEmpty()) {
                        for (Restaurant r : restaurants) { %>
                        <tr>
                            <td><%= r.getRestaurantId() %></td>
                            <td><%= r.getName() %></td>
                            <td><%= r.getOwnerName() != null ? r.getOwnerName() : "N/A" %></td>
                            <td><%= r.getDescription() %></td>
                            <td><button class="btn-delete">Block</button></td>
                        </tr>
                    <% } } else { %>
                        <tr><td colspan="5">No restaurants found.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
