<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.MenuItem" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<MenuItem> menu = (List<MenuItem>) request.getAttribute("menu");
    Cart cart = (Cart) session.getAttribute("cart");
    if (cart == null) {
        cart = new Cart();
    }
    int cartRestaurantId = cart.getRestaurantId();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= restaurant != null ? restaurant.getName() : "Menu" %> - FoodieFinds</title>
    <link rel="stylesheet" href="styleMain.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <header>
        <div class="header-content">
            <a href="restaurants" class="logo-link"><h1 class="logo">FoodieFinds</h1></a>
            <nav class="header-nav">
                <!-- UPDATED: Dynamic Login/Profile/Logout Section -->
                <% if (user != null) { %>
                    <a href="user-profile" class="nav-item"><span>Welcome, <%= user.getName().split(" ")[0] %></span></a>
                    <a href="logout" class="nav-item"><span>Logout</span></a>
                <% } else { %>
                    <a href="login.jsp" class="nav-item"><span>Sign In</span></a>
                <% } %>

                <a href="cart" class="nav-item cart-link"><span>Cart</span></a>
            </nav>
        </div>
    </header>

    <main>
        <% if (restaurant != null) { %>
        <div class="restaurant-header">
            <img src="<%= restaurant.getImageUrl() %>" alt="<%= restaurant.getName() %>">
            <div class="restaurant-details">
                <h1><%= restaurant.getName() %></h1>
                <p><%= restaurant.getDescription() %></p>
                <div class="info-row">
                    <span class="rating">⭐ <%= restaurant.getRating() %></span>
                    <span class="eta"><%= restaurant.getEta() %></span>
                </div>
            </div>
        </div>

        <div class="menu-container">
            <h2>Menu</h2>
            <% if (menu != null && !menu.isEmpty()) {
                for (MenuItem item : menu) { 
                    CartItem cartItem = cart.getItems().get(item.getMenuItemId());
                    int quantity = (cartItem != null) ? cartItem.getQuantity() : 0;
            %>
                <div class="menu-item" id="menu-item-<%= item.getMenuItemId() %>">
                    <div class="item-info">
                        <span class="veg-indicator <%= item.isVeg() ? "veg" : "non-veg" %>">●</span>
                        <h4><%= item.getName() %></h4>
                        <p class="item-price">₹<%= String.format("%.2f", item.getPrice()) %></p>
                        <p class="item-description"><%= item.getDescription() %></p>
                    </div>
                    <div class="item-action">
                        <% if (quantity == 0) { %>
                            <button class="add-btn" onclick="confirmAndAddToCart('add', <%= item.getMenuItemId() %>, <%= restaurant.getRestaurantId() %>)">ADD</button>
                        <% } else { %>
                            <div class="quantity-form">
                                <button class="quantity-btn" onclick="updateCart('update', <%= item.getMenuItemId() %>, <%= restaurant.getRestaurantId() %>, <%= quantity - 1 %>)">-</button>
                                <span class="quantity-text"><%= quantity %></span>
                                <button class="quantity-btn" onclick="updateCart('update', <%= item.getMenuItemId() %>, <%= restaurant.getRestaurantId() %>, <%= quantity + 1 %>)">+</button>
                            </div>
                        <% } %>
                    </div>
                </div>
                <% }
            } else { %>
                <p>This restaurant has not added a menu yet.</p>
            <% } %>
        </div>
        <% } else { %>
            <h1>Restaurant not found.</h1>
        <% } %>
    </main>

    <script>
        const cartRestaurantId = <%= cartRestaurantId %>;

        function confirmAndAddToCart(action, menuItemId, newRestaurantId) {
            if (cartRestaurantId !== 0 && cartRestaurantId !== newRestaurantId) {
                const userConfirmed = confirm("Your cart contains items from another restaurant. Would you like to clear your cart and add this item instead?");
                if (userConfirmed) {
                    updateCart(action, menuItemId, newRestaurantId);
                }
            } else {
                updateCart(action, menuItemId, newRestaurantId);
            }
        }

        function updateCart(action, menuItemId, restaurantId, quantity) {
            const formData = new URLSearchParams();
            formData.append('action', action);
            formData.append('menuItemId', menuItemId);
            formData.append('restaurantId', restaurantId);
            if (quantity !== undefined) {
                formData.append('quantity', quantity);
            }

            fetch('cart', {
                method: 'POST',
                body: formData
            }).then(response => {
                if (response.ok) {
                    window.location.reload();
                } else {
                    console.error('Failed to update cart.');
                }
            }).catch(error => console.error('Error:', error));
        }
    </script>
</body>
</html>
