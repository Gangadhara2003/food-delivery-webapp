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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao;

    @Override
    public void init() {
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();
        String role = request.getParameter("role");

        // --- DEBUGGING: Print what the servlet receives from the form ---
        System.out.println("--- Login Attempt ---");
        System.out.println("Email from form: " + email);
        System.out.println("Password from form: " + password);
        System.out.println("Role from form: " + role);

        User user = userDao.getUserByEmail(email);
        
        // --- DEBUGGING: Print what the database returned ---
        if (user != null) {
            System.out.println("User found in DB: " + user.getName());
            System.out.println("Password in DB: " + user.getPassword());
            System.out.println("Role in DB: " + user.getRole());
        } else {
            System.out.println("User not found in DB for email: " + email);
        }
        
        // Authentication logic
        if (user != null && user.getPassword().equals(password) && user.getRole().equalsIgnoreCase(role)) {
            System.out.println("Login SUCCESSFUL.");
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            switch (user.getRole()) {
                case "Admin":
                    response.sendRedirect("adminDashboard.jsp");
                    break;
                case "Restaurant":
                    response.sendRedirect("restaurantDashboard.jsp");
                    break;
                case "User":
                default:
                    response.sendRedirect("restaurants");
                    break;
            }
        } else {
            System.out.println("Login FAILED.");
            request.setAttribute("errorMessage", "Invalid email, password, or role. Please check your credentials.");
            
            String loginPage = "login.jsp";
            if ("Admin".equalsIgnoreCase(role) || "Restaurant".equalsIgnoreCase(role)) {
                loginPage = "login.jsp?role=" + role;
            }
            request.getRequestDispatcher(loginPage).forward(request, response);
        }
    }
}
