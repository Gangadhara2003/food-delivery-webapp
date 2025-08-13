package com.tap.controller;

import com.tap.dao.OrderDao;
import com.tap.dao.OrderDaoImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/order-history")
public class OrderHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDao orderDao;

    @Override
    public void init() {
        orderDao = new OrderDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        
        // Fetch all orders for the currently logged-in user
        List<Order> orders = orderDao.getOrdersByUserId(user.getUserId());
        
        // Set the list of orders as an attribute for the JSP page
        request.setAttribute("orders", orders);
        
        // Forward the request to the new orderHistory.jsp page
        request.getRequestDispatcher("orderHistory.jsp").forward(request, response);
    }
}
