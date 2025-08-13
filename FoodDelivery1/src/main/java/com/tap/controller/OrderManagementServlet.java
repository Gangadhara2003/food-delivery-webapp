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

@WebServlet("/order-management")
public class OrderManagementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDao orderDao;

    @Override
    public void init() {
        orderDao = new OrderDaoImpl();
    }

    // Displays the order management page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"Restaurant".equals(user.getRole())) {
            response.sendRedirect("login.jsp?role=Restaurant");
            return;
        }

        List<Order> orders = orderDao.getOrdersByRestaurantId(user.getRestaurantId());
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("manageOrders.jsp").forward(request, response);
    }

    // Handles the form submission for updating an order's status
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String newStatus = request.getParameter("status");
        
        orderDao.updateOrderStatus(orderId, newStatus);
        
        // Redirect back to the management page to see the change
        response.sendRedirect("order-management");
    }
}
