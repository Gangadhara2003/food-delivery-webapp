<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User adminUser = (User) session.getAttribute("user");
    if (adminUser == null || !"Admin".equals(adminUser.getRole())) {
        response.sendRedirect("login.jsp?role=Admin");
        return;
    }
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Admin Panel</title>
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
            <h1>User Management</h1>
            <p>View and manage all customer and restaurant owner accounts.</p>
        </div>
        <div class="items-list-card">
            <h2>All Users</h2>
            <table>
                <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (users != null && !users.isEmpty()) {
                        for (User user : users) { %>
                        <tr>
                            <td><%= user.getUserId() %></td>
                            <td><%= user.getName() %></td>
                            <td><%= user.getEmail() %></td>
                            <td><span class="role-badge role-<%= user.getRole().toLowerCase() %>"><%= user.getRole() %></span></td>
                            <td><button class="btn-delete">Delete</button></td>
                        </tr>
                    <% } } else { %>
                        <tr><td colspan="5">No users found.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
