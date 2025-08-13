<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    Cart cart = (Cart) request.getAttribute("cart");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - FoodieFinds</title>
    <link rel="stylesheet" href="styleMain.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <header>
        <div class="header-content">
            <a href="restaurants" class="logo-link"><h1 class="logo">FoodieFinds</h1></a>
        </div>
    </header>

    <main>
        <div class="checkout-container">
            <h1>Review Your Order</h1>
            
            <% if (restaurant != null && cart != null && !cart.getItems().isEmpty()) { %>
                <div class="checkout-content">
                    <div class="order-details">
                        <div class="checkout-restaurant-card">
                            <h3>Ordering From:</h3>
                            <p><%= restaurant.getName() %></p>
                        </div>
                        <h3>Items in Your Order</h3>
                        <div class="checkout-items-list">
                            <% for (CartItem item : cart.getItems().values()) { %>
                                <div class="checkout-item">
                                    <span class="veg-indicator <%= item.isVeg() ? "veg" : "non-veg" %>">●</span>
                                    <span class="item-name"><%= item.getName() %> (x<%= item.getQuantity() %>)</span>
                                    <span class="item-price">₹<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %></span>
                                </div>
                            <% } %>
                        </div>
                    </div>

                    <div class="order-summary">
                        <h3>Price Details</h3>
                        <div class="summary-row">
                            <span>Item Total</span>
                            <span>₹<%= String.format("%.2f", cart.getTotal()) %></span>
                        </div>
                        <div class="summary-row">
                            <span>Delivery Fee</span>
                            <span>₹50.00</span>
                        </div>
                        <div class="summary-row total">
                            <span>To Pay</span>
                            <span>₹<%= String.format("%.2f", cart.getTotal() + 50.00) %></span>
                        </div>
                        <!-- UPDATED: This is now a form that submits the order -->
                        <form action="order" method="post">
                            <button type="submit" class="btn-checkout">CONFIRM ORDER</button>
                        </form>
                    </div>
                </div>
            <% } else { %>
                <p>There was an error loading your order.</p>
            <% } %>
        </div>
    </main>
</body>
</html>
