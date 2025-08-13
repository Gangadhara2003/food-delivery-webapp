package com.tap.controller;

import com.tap.dao.RestaurantDao;
import com.tap.dao.RestaurantDaoImpl;
import com.tap.model.Restaurant;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDao restaurantDao;

    @Override
    public void init() {
        restaurantDao = new RestaurantDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Restaurant> restaurantList = restaurantDao.getAllRestaurants();
        request.setAttribute("restaurantList", restaurantList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("restaurants.jsp");
        dispatcher.forward(request, response);
    }
}
