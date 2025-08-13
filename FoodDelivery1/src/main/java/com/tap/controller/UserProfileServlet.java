package com.tap.controller;

import com.tap.dao.UserDao;
import com.tap.dao.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user-profile")
public class UserProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao;

    @Override
    public void init() {
        userDao = new UserDaoImpl();
    }

    // Displays the profile page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        request.getRequestDispatcher("userProfile.jsp").forward(request, response);
    }

    // Handles form submissions for updating profile details or password
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("updateDetails".equals(action)) {
            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setAddress(request.getParameter("address"));
            userDao.updateUser(user);
            request.setAttribute("successMessage", "Your details have been updated successfully!");

        } else if ("updatePassword".equals(action)) {
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (newPassword != null && !newPassword.isEmpty() && newPassword.equals(confirmPassword)) {
                userDao.updatePassword(user.getUserId(), newPassword);
                request.setAttribute("successMessage", "Your password has been changed successfully!");
            } else {
                request.setAttribute("errorMessage", "Passwords do not match. Please try again.");
            }
        }
        
        // Forward back to the profile page to show success/error messages
        request.getRequestDispatcher("userProfile.jsp").forward(request, response);
    }
}
