package com.tap.controller;

import com.tap.dao.RestaurantDao;
import com.tap.dao.RestaurantDaoImpl;
import com.tap.model.Cart;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDao restaurantDao;

    @Override
    public void init() {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false); // Don't create a new session if one doesn't exist
        
        if (session == null || session.getAttribute("cart") == null) {
            // If there's no session or no cart, redirect to the main page
            response.sendRedirect("restaurants");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        
        if (cart.getItems().isEmpty()) {
            // If the cart is empty, redirect to the cart page which will show an "empty" message
            response.sendRedirect("cart");
            return;
        }
        
        // Get the restaurant details using the ID stored in the cart
        Restaurant restaurant = restaurantDao.getRestaurantById(cart.getRestaurantId());
        
        // Set the restaurant and cart as attributes for the JSP
        request.setAttribute("restaurant", restaurant);
        request.setAttribute("cart", cart);
        
        // Forward to the new checkout.jsp page
        RequestDispatcher dispatcher = request.getRequestDispatcher("checkout.jsp");
        dispatcher.forward(request, response);
    }
}
