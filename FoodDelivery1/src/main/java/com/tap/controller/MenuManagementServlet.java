package com.tap.controller;

import com.tap.dao.MenuDao;
import com.tap.dao.MenuDaoImpl;
import com.tap.model.MenuItem;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/manage-menu")
public class MenuManagementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDao menuDao;

    @Override
    public void init() {
        menuDao = new MenuDaoImpl();
    }

    // This method displays the menu management page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"Restaurant".equals(user.getRole())) {
            response.sendRedirect("login.jsp?role=Restaurant");
            return;
        }

        // --- DEBUGGING: Print information to the console ---
        System.out.println("--- MenuManagementServlet doGet ---");
        System.out.println("User: " + user.getName());
        System.out.println("Fetching menu for restaurantId: " + user.getRestaurantId());

        List<MenuItem> menu = menuDao.getMenuByRestaurantId(user.getRestaurantId());

        System.out.println("Found " + menu.size() + " menu items in the database.");
        // --- END DEBUGGING ---

        request.setAttribute("menu", menu);
        request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
    }

    // This method handles adding or deleting a menu item
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"Restaurant".equals(user.getRole())) {
            response.sendRedirect("login.jsp?role=Restaurant");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            boolean isVeg = "on".equals(request.getParameter("isVeg"));

            MenuItem newItem = new MenuItem(0, user.getRestaurantId(), name, description, price, isVeg);
            menuDao.addMenuItem(newItem);

        } else if ("delete".equals(action)) {
            int menuItemId = Integer.parseInt(request.getParameter("menuItemId"));
            menuDao.deleteMenuItem(menuItemId);
        }

        response.sendRedirect("manage-menu");
    }
}
