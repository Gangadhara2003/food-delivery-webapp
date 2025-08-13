package com.tap.dao;

import com.tap.model.MenuItem;
import com.tap.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MenuDaoImpl implements MenuDao {

    @Override
    public List<MenuItem> getMenuByRestaurantId(int restaurantId) {
        List<MenuItem> menu = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE restaurantId = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            
            preparedStatement.setInt(1, restaurantId);
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    menu.add(new MenuItem(
                        resultSet.getInt("menuItemId"),
                        resultSet.getInt("restaurantId"),
                        resultSet.getString("name"),
                        resultSet.getString("description"),
                        resultSet.getDouble("price"),
                        resultSet.getBoolean("isVeg")
                    ));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(); // This will print any database errors to the console
        }
        return menu;
    }
    
    @Override
    public void addMenuItem(MenuItem menuItem) {
        String sql = "INSERT INTO menu_items (restaurantId, name, description, price, isVeg) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            
            preparedStatement.setInt(1, menuItem.getRestaurantId());
            preparedStatement.setString(2, menuItem.getName());
            preparedStatement.setString(3, menuItem.getDescription());
            preparedStatement.setDouble(4, menuItem.getPrice());
            preparedStatement.setBoolean(5, menuItem.isVeg());
            
            preparedStatement.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenuItem(int menuItemId) {
        String sql = "DELETE FROM menu_items WHERE menuItemId = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            
            preparedStatement.setInt(1, menuItemId);
            preparedStatement.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}