<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Cart cart = (Cart) session.getAttribute("cart");
    if (cart == null) {
        cart = new Cart(); // Create an empty cart if none exists
    }
    Map<Integer, CartItem> items = cart.getItems();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - FoodieFinds</title>
    <link rel="stylesheet" href="styleMain.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

    <header>
        <div class="header-content">
            <a href="restaurants" class="logo-link"><h1 class="logo">FoodieFinds</h1></a>
        </div>
    </header>

    <main>
        <div class="cart-page-container">
            <h1>Your Shopping Cart</h1>
            <% if (items.isEmpty()) { %>
                <div class="cart-empty">
                    <p>Your cart is empty. Let's find something delicious!</p>
                    <a href="restaurants" class="btn-primary">Browse Restaurants</a>
                </div>
            <% } else { %>
                <div class="cart-contents">
                    <div class="cart-items">
                        <% for (CartItem item : items.values()) { %>
                            <div class="cart-item-card">
                                <div class="item-info">
                                    <span class="veg-indicator <%= item.isVeg() ? "veg" : "non-veg" %>">●</span>
                                    <h4><%= item.getName() %></h4>
                                    <p class="item-price">₹<%= String.format("%.2f", item.getPrice()) %></p>
                                </div>
                                <div class="item-action">
                                     <form action="cart" method="post" class="quantity-form">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="menuItemId" value="<%= item.getMenuItemId() %>">
                                        <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                                        <input type="hidden" name="sourcePage" value="cart">
                                        <button type="submit" name="quantity" value="<%= item.getQuantity() - 1 %>" class="quantity-btn">-</button>
                                        <span class="quantity-text"><%= item.getQuantity() %></span>
                                        <button type="submit" name="quantity" value="<%= item.getQuantity() + 1 %>" class="quantity-btn">+</button>
                                    </form>
                                </div>
                            </div>
                        <% } %>
                    </div>
                    <div class="cart-summary">
                        <h3>Order Summary</h3>
                        <div class="summary-row">
                            <span>Item Total</span>
                            <span>₹<%= String.format("%.2f", cart.getTotal()) %></span>
                        </div>
                        <div class="summary-row total">
                            <span>Grand Total</span>
                            <span>₹<%= String.format("%.2f", cart.getTotal()) %></span>
                        </div>
                        <!-- UPDATED: This is now a link to the checkout servlet -->
                        <a href="checkout" class="btn-checkout">PROCEED TO CHECKOUT</a>
                    </div>
                </div>
            <% } %>
        </div>
    </main>
</body>
</html>
