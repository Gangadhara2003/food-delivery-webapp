package com.tap.controller;

import com.tap.dao.OrderDao;
import com.tap.dao.OrderDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDao orderDao;

    @Override
    public void init() {
        orderDao = new OrderDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("user") == null || session.getAttribute("cart") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart.getItems().isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        // 1. Create the Order object
        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setRestaurantId(cart.getRestaurantId());
        order.setTotalAmount(cart.getTotal() + 50.00); // Including delivery fee
        order.setStatus("Pending");
        
        // 2. Create the list of OrderItem objects
        List<OrderItem> orderItems = new ArrayList<>();
        for(CartItem cartItem : cart.getItems().values()) {
            OrderItem orderItem = new OrderItem();
            orderItem.setMenuItemId(cartItem.getMenuItemId());
            orderItem.setName(cartItem.getName());
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setPrice(cartItem.getPrice());
            orderItems.add(orderItem);
        }
        order.setItems(orderItems);
        
        // 3. Save the order to the database
        orderDao.addOrder(order);
        
        // 4. Clear the cart from the session
        session.removeAttribute("cart");
        
        // 5. Set the order details in the request to show on the confirmation page
        request.setAttribute("order", order);
        
        // 6. Forward to the confirmation page
        request.getRequestDispatcher("orderConfirmation.jsp").forward(request, response);
    }
}
