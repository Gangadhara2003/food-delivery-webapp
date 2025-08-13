package com.tap.dao;

import com.tap.model.Restaurant;
import com.tap.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement; // <-- This is the required import
import java.util.ArrayList;
import java.util.List;

public class RestaurantDaoImpl implements RestaurantDao {

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);
             ResultSet resultSet = preparedStatement.executeQuery()) {
            while (resultSet.next()) {
                restaurants.add(new Restaurant(
                    resultSet.getInt("restaurantId"),
                    resultSet.getString("name"),
                    resultSet.getString("description"),
                    resultSet.getString("eta"),
                    resultSet.getDouble("rating"),
                    resultSet.getString("imageUrl")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }

    @Override
    public Restaurant getRestaurantById(int restaurantId) {
        Restaurant restaurant = null;
        String sql = "SELECT * FROM restaurants WHERE restaurantId = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, restaurantId);
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    restaurant = new Restaurant(
                        resultSet.getInt("restaurantId"),
                        resultSet.getString("name"),
                        resultSet.getString("description"),
                        resultSet.getString("eta"),
                        resultSet.getDouble("rating"),
                        resultSet.getString("imageUrl")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurant;
    }

    @Override
    public int addRestaurant(Restaurant restaurant) {
        String sql = "INSERT INTO restaurants (name, description, eta, rating, imageUrl) VALUES (?, ?, ?, ?, ?)";
        int generatedId = 0;
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            preparedStatement.setString(1, restaurant.getName());
            preparedStatement.setString(2, restaurant.getDescription());
            preparedStatement.setString(3, restaurant.getEta());
            preparedStatement.setDouble(4, restaurant.getRating());
            preparedStatement.setString(5, restaurant.getImageUrl());
            if (preparedStatement.executeUpdate() > 0) {
                try (ResultSet rs = preparedStatement.getGeneratedKeys()) {
                    if (rs.next()) {
                        generatedId = rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return generatedId;
    }

    @Override
    public List<Restaurant> getAllRestaurantsWithOwners() {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT r.*, u.name as ownerName FROM restaurants r LEFT JOIN users u ON r.restaurantId = u.restaurantId";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);
             ResultSet resultSet = preparedStatement.executeQuery()) {
            while (resultSet.next()) {
                Restaurant restaurant = new Restaurant(
                    resultSet.getInt("restaurantId"),
                    resultSet.getString("name"),
                    resultSet.getString("description"),
                    resultSet.getString("eta"),
                    resultSet.getDouble("rating"),
                    resultSet.getString("imageUrl")
                );
                restaurant.setOwnerName(resultSet.getString("ownerName"));
                restaurants.add(restaurant);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }
    
    @Override
    public List<Restaurant> searchRestaurants(String query) {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE name LIKE ? OR description LIKE ?";
        
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            
            String searchQuery = "%" + query + "%";
            preparedStatement.setString(1, searchQuery);
            preparedStatement.setString(2, searchQuery);
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    restaurants.add(new Restaurant(
                        resultSet.getInt("restaurantId"),
                        resultSet.getString("name"),
                        resultSet.getString("description"),
                        resultSet.getString("eta"),
                        resultSet.getDouble("rating"),
                        resultSet.getString("imageUrl")
                    ));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }
}