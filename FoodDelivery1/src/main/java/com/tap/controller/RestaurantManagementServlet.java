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

@WebServlet("/manage-restaurants")
public class RestaurantManagementServlet extends HttpServlet {
    private RestaurantDao restaurantDao;
    @Override
    public void init() {
        restaurantDao = new RestaurantDaoImpl();
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Restaurant> restaurants = restaurantDao.getAllRestaurantsWithOwners();
        request.setAttribute("restaurants", restaurants);
        request.getRequestDispatcher("manageRestaurants.jsp").forward(request, response);
    }
}
