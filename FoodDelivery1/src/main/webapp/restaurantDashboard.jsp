<%@ page import="com.tap.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"Restaurant".equals(user.getRole())) {
        response.sendRedirect("login.jsp?role=Restaurant");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Dashboard - FoodieFinds</title>
    <link rel="stylesheet" href="styleDashboard.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <header class="dashboard-header">
        <div class="header-content">
            <h1 class="logo">FoodieFinds</h1>
            <nav class="header-nav">
                <span class="nav-item">Welcome, <%= user.getName().split(" ")[0] %></span>
                <a href="logout" class="nav-item logout-link">Logout</a>
            </nav>
        </div>
    </header>

    <main class="main-content">
        <div class="content-header">
            <h1>Dashboard</h1>
            <p>Here's a summary of your restaurant's activity.</p>
        </div>
        
        <div class="dashboard-grid">
            <div class="dashboard-card">
                <div class="card-icon bg-blue">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                </div>
                <h3>Menu Management</h3>
                <p>Add, edit, or remove items from your restaurant's menu.</p>
                <a href="manage-menu" class="btn-primary">Manage Menu</a>
            </div>
            <div class="dashboard-card">
                <div class="card-icon bg-green">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 16 12 14 15 10 15 8 12 2 12"></polyline><path d="M5.45 5.11L2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.45-6.89A2 2 0 0 0 16.76 4H7.24a2 2 0 0 0-1.79 1.11z"></path></svg>
                </div>
                <h3>Order Management</h3>
                <p>View and manage incoming customer orders and their status.</p>
                <a href="order-management" class="btn-primary">View Orders</a>
            </div>
            <div class="dashboard-card">
                <div class="card-icon bg-yellow">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                </div>
                <h3>Profile Settings</h3>
                <p>Update your account details and restaurant information.</p>
                <a href="profile-management" class="btn-primary">Update Profile</a>
            </div>
        </div>
    </main>
</body>
</html>
