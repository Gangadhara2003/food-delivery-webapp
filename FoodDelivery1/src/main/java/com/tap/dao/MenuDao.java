package com.tap.dao;

import com.tap.model.MenuItem;
import java.util.List;

public interface MenuDao {
    List<MenuItem> getMenuByRestaurantId(int restaurantId);
    void addMenuItem(MenuItem menuItem);    // NEW METHOD
    void deleteMenuItem(int menuItemId); // NEW METHOD
}
