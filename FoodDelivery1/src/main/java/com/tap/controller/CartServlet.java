package com.tap.controller;

import com.tap.dao.MenuDao;
import com.tap.dao.MenuDaoImpl;
import com.tap.model.Cart;
import com.tap.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        int menuItemId = Integer.parseInt(request.getParameter("menuItemId"));
        
        // This parameter will tell us where the request came from
        String sourcePage = request.getParameter("sourcePage");

        if ("add".equals(action) || "update".equals(action)) {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            MenuDao menuDao = new MenuDaoImpl();
            MenuItem menuItem = menuDao.getMenuByRestaurantId(restaurantId).stream()
                                       .filter(item -> item.getMenuItemId() == menuItemId)
                                       .findFirst().orElse(null);

            if (menuItem == null) {
                response.sendRedirect("restaurants");
                return;
            }

            if ("add".equals(action)) {
                cart.addItem(menuItem);
            } else { // "update" action
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                cart.updateItem(menuItemId, quantity);
            }
        } else if ("remove".equals(action)) {
            cart.removeItem(menuItemId);
        }

        // UPDATED: Smarter redirect logic
        if ("cart".equals(sourcePage)) {
            // If the action was initiated from the cart page, redirect back to the cart page.
            response.sendRedirect("cart");
        } else {
            // Otherwise, redirect back to the menu page (the default behavior).
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            response.sendRedirect("menu?restaurantId=" + restaurantId);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}
