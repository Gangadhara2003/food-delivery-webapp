<%@ page import="com.tap.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - FoodieFinds</title>
    <link rel="stylesheet" href="styleDashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <!--<header class="dashboard-header">
        <div class="header-content">
            <a href="restaurants" class="logo">FoodieFinds</a>
            <nav class="header-nav">
                <span class="nav-item">Welcome, <%= user.getName().split(" ")[0] %></span>
                <a href="logout" class="nav-item logout-link">Logout</a>
            </nav>
        </div>
    </header>-->

    <main class="main-content">
        <div class="profile-container">
            <div class="content-header">
                <h1>My Profile</h1>
                <p>Update your personal details and manage your account.</p>
            </div>

            <% if (successMessage != null) { %><p class="success-message"><%= successMessage %></p><% } %>
            <% if (errorMessage != null) { %><p class="error-message"><%= errorMessage %></p><% } %>

            <!-- NEW: Order History Card -->
            <div class="profile-card">
                <h2>Order History</h2>
                <p>View your past orders and track their status.</p>
                <a href="order-history" class="btn-primary">View My Orders</a>
            </div>

            <div class="profile-card">
                <h2>Your Details</h2>
                <form action="user-profile" method="post">
                    <input type="hidden" name="action" value="updateDetails">
                    <div class="input-group"><label for="name">Full Name</label><input type="text" id="name" name="name" value="<%= user.getName() %>" required></div>
                    <div class="input-group"><label for="email">Email</label><input type="email" id="email" name="email" value="<%= user.getEmail() %>" required></div>
                    <div class="input-group"><label for="address">Address</label><input type="text" id="address" name="address" value="<%= user.getAddress() %>" required></div>
                    <button type="submit" class="btn-primary">Update Details</button>
                </form>
            </div>

            <div class="profile-card">
                <h2>Change Password</h2>
                <form action="user-profile" method="post">
                    <input type="hidden" name="action" value="updatePassword">
                    <div class="input-group"><label for="newPassword">New Password</label><input type="password" id="newPassword" name="newPassword" required></div>
                    <div class="input-group"><label for="confirmPassword">Confirm New Password</label><input type="password" id="confirmPassword" name="confirmPassword" required></div>
                    <button type="submit" class="btn-primary">Change Password</button>
                </form>
            </div>
        </div>
    </main>
</body>
</html>
