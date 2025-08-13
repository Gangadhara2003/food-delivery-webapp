<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.MenuItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    List<MenuItem> menu = (List<MenuItem>) request.getAttribute("menu");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Menu - FoodieFinds</title>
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
        <div class="management-container">
            <div class="content-header">
                <h1>Manage Your Menu</h1>
            </div>
            <div class="form-card">
                <h2>Add New Item</h2>
                <form action="manage-menu" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="form-row">
                        <div class="input-group"><label for="name">Item Name</label><input type="text" id="name" name="name" required></div>
                        <div class="input-group"><label for="price">Price (₹)</label><input type="number" id="price" name="price" step="0.01" required></div>
                    </div>
                    <div class="input-group"><label for="description">Description</label><textarea id="description" name="description" rows="3" required></textarea></div>
                    <div class="checkbox-group"><input type="checkbox" id="isVeg" name="isVeg" checked><label for="isVeg">Vegetarian</label></div>
                    <button type="submit" class="btn-primary">Add Item</button>
                </form>
            </div>
            <div class="items-list-card">
                <h2>Current Menu</h2>
                <% if (menu != null && !menu.isEmpty()) { %>
                    <table>
                        <thead><tr><th>Name</th><th>Price</th><th>Type</th><th>Action</th></tr></thead>
                        <tbody>
                            <% for (MenuItem item : menu) { %>
                                <tr>
                                    <td><%= item.getName() %></td>
                                    <td>₹<%= String.format("%.2f", item.getPrice()) %></td>
                                    <td><%= item.isVeg() ? "Veg" : "Non-Veg" %></td>
                                    <td>
                                        <form action="manage-menu" method="post"><input type="hidden" name="action" value="delete"><input type="hidden" name="menuItemId" value="<%= item.getMenuItemId() %>"><button type="submit" class="btn-delete">Delete</button></form>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } else { %><p>Your menu is empty.</p><% } %>
            </div>
        </div>
    </main>
</body>
</html>
