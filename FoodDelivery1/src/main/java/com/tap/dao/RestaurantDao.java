package com.tap.dao;

import com.tap.model.Restaurant;
import java.util.List;

public interface RestaurantDao {
    List<Restaurant> getAllRestaurants();
    Restaurant getRestaurantById(int restaurantId);
    int addRestaurant(Restaurant restaurant);
    List<Restaurant> getAllRestaurantsWithOwners();
    List<Restaurant> searchRestaurants(String query);
}