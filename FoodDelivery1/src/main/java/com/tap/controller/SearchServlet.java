package com.tap.controller;

import com.tap.dao.RestaurantDao;
import com.tap.dao.RestaurantDaoImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDao restaurantDao;

    @Override
    public void init() {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String query = request.getParameter("query");
        List<Restaurant> searchResults = null;

        if (query != null && !query.trim().isEmpty()) {
            searchResults = restaurantDao.searchRestaurants(query.trim());
        } else {
            // If the search is empty, just show all restaurants
            searchResults = restaurantDao.getAllRestaurants();
        }
        
        request.setAttribute("restaurantList", searchResults);
        request.setAttribute("searchQuery", query); // To show the user what they searched for
        request.getRequestDispatcher("restaurants.jsp").forward(request, response);
    }
}
