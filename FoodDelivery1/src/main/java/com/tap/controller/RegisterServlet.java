package com.tap.controller;
import com.tap.dao.*;
import com.tap.model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDao userDao;
    private RestaurantDao restaurantDao;
    @Override
    public void init() {
        userDao = new UserDaoImpl();
        restaurantDao = new RestaurantDaoImpl();
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String role = request.getParameter("role");
        User user = new User();
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setRole(role);
        user.setAddress(request.getParameter("address"));
        boolean success = false;
        if ("Restaurant".equalsIgnoreCase(role)) {
            Restaurant restaurant = new Restaurant();
            restaurant.setName(request.getParameter("restaurantName"));
            restaurant.setDescription(request.getParameter("cuisineType"));
            restaurant.setEta(request.getParameter("eta"));
            restaurant.setImageUrl(request.getParameter("imageUrl"));
            restaurant.setRating(4.0);
            int restId = restaurantDao.addRestaurant(restaurant);
            if (restId > 0) {
                user.setRestaurantId(restId);
                success = userDao.addUser(user);
            }
        } else {
            success = userDao.addUser(user);
        }
        if (success) {
            response.sendRedirect("login.jsp");
        } else {
            request.setAttribute("errorMessage", "Registration failed. Email may be in use.");
            request.getRequestDispatcher("register.jsp?role=" + role).forward(request, response);
        }
    }
}
