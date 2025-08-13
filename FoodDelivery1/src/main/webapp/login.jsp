<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String roleParam = request.getParameter("role");
    String role = "User"; // Default to User
    if ("Admin".equalsIgnoreCase(roleParam) || "Restaurant".equalsIgnoreCase(roleParam)) {
        role = roleParam;
    }
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= role %> Login - FoodieFinds</title>
    <link rel="stylesheet" href="styleLogin.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="login-container">
        <div class="login-box">
            <h1><%= "User".equals(role) ? "Welcome Back!" : role + " Login" %></h1>
            <p><%= "User".equals(role) ? "Login to continue ordering." : "Access your dashboard." %></p>
            
            <% if (errorMessage != null) { %>
                <p class="error-message"><%= errorMessage %></p>
            <% } %>

            <form action="login" method="post">
                <input type="hidden" name="role" value="<%= role %>">
                <div class="input-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="input-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <button type="submit" class="btn-login">Login as <%= role %></button>
            </form>
            
            <div class="login-footer">
                <% if ("User".equals(role)) { %>
                    <p>Don't have an account? <a href="register.jsp?role=User">Sign Up</a></p>
                    <div class="other-logins">
                        <a href="login.jsp?role=Restaurant">Restaurant Login</a> | 
                        <a href="login.jsp?role=Admin">Admin Login</a>
                    </div>
                <% } else if ("Restaurant".equals(role)) { %>
                    <!-- UPDATED: Added registration link for restaurants -->
                    <p>Want to partner with us? <a href="register.jsp?role=Restaurant">Register Here</a></p>
                    <p><a href="login.jsp">Back to Customer Login</a></p>
                <% } else { // Admin %>
                    <p><a href="login.jsp">Back to Customer Login</a></p>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>
