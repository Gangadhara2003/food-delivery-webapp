package com.tap.controller;

import com.tap.dao.MenuDao;
import com.tap.dao.MenuDaoImpl;
import com.tap.dao.RestaurantDao;
import com.tap.dao.RestaurantDaoImpl;
import com.tap.model.MenuItem;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDao menuDao;
    private RestaurantDao restaurantDao;

    @Override
    public void init() {
        menuDao = new MenuDaoImpl();
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get the restaurant ID from the URL parameter
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
        
        // Fetch the restaurant's details
        Restaurant restaurant = restaurantDao.getRestaurantById(restaurantId);
        
        // Fetch the menu for that restaurant
        List<MenuItem> menu = menuDao.getMenuByRestaurantId(restaurantId);
        
        // Set both as request attributes to be used by the JSP
        request.setAttribute("restaurant", restaurant);
        request.setAttribute("menu", menu);
        
        // Forward to the new menu.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("menu.jsp");
        dispatcher.forward(request, response);
    }
}
