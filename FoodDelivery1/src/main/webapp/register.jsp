<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String role = request.getParameter("role");
    boolean isRestaurant = "Restaurant".equalsIgnoreCase(role);
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= isRestaurant ? "Restaurant" : "User" %> Registration</title>
    <link rel="stylesheet" href="styleLogin.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="login-container">
        <div class="login-box">
            <h1>Create Account</h1>
            <p><%= isRestaurant ? "Partner with us!" : "Sign up to start ordering." %></p>

            <% if (errorMessage != null) { %>
                <p class="error-message"><%= errorMessage %></p>
            <% } %>

            <form action="register" method="post">
                <input type="hidden" name="role" value="<%= isRestaurant ? "Restaurant" : "User" %>">
                
                <div class="input-group">
                    <label for="name"><%= isRestaurant ? "Owner's Full Name" : "Full Name" %></label>
                    <input type="text" id="name" name="name" required>
                </div>
                <div class="input-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="input-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="input-group">
                    <label for="address">Address</label>
                    <input type="text" id="address" name="address" required>
                </div>

                <% if (isRestaurant) { %>
                    <hr class="form-divider">
                    <h3>Restaurant Details</h3>
                    <div class="input-group">
                        <label for="restaurantName">Restaurant Name</label>
                        <input type="text" id="restaurantName" name="restaurantName" required>
                    </div>
                    <div class="input-group">
                        <label for="cuisineType">Cuisine Type</label>
                        <input type="text" id="cuisineType" name="cuisineType" required>
                    </div>
                    <div class="input-group">
                        <label for="eta">Estimated Delivery Time</label>
                        <input type="text" id="eta" name="eta" required>
                    </div>
                     <div class="input-group">
                        <label for="imageUrl">Restaurant Image URL</label>
                        <input type="url" id="imageUrl" name="imageUrl" required>
                    </div>
                <% } %>
                
                <button type="submit" class="btn-login">Register</button>
            </form>
            
            <div class="login-footer">
                <p>Already have an account? <a href="login.jsp">Log In</a></p>
            </div>
        </div>
    </div>
</body>
</html>