package com.tap.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
    private Map<Integer, CartItem> items;
    private int restaurantId; // NEW: To track which restaurant the cart belongs to

    public Cart() {
        this.items = new HashMap<>();
        this.restaurantId = 0; // 0 indicates no restaurant is set yet
    }

    // UPDATED: The addItem method now includes the single-restaurant logic
    public void addItem(MenuItem menuItem) {
        // Check if the new item is from a different restaurant
        if (this.restaurantId != 0 && this.restaurantId != menuItem.getRestaurantId()) {
            // If so, clear the entire cart before adding the new item
            clearCart();
        }
        
        // Set the cart's restaurantId to the new item's restaurantId
        this.restaurantId = menuItem.getRestaurantId();

        // Add or increment the item as before
        if (items.containsKey(menuItem.getMenuItemId())) {
            items.get(menuItem.getMenuItemId()).incrementQuantity();
        } else {
            items.put(menuItem.getMenuItemId(), new CartItem(menuItem));
        }
    }

    // Update the quantity of an item in the cart
    public void updateItem(int menuItemId, int quantity) {
        if (items.containsKey(menuItemId)) {
            if (quantity > 0) {
                items.get(menuItemId).setQuantity(quantity);
            } else {
                removeItem(menuItemId); // Remove if quantity is 0 or less
            }
        }
    }
    
    // Remove an item from the cart completely
    public void removeItem(int menuItemId) {
        items.remove(menuItemId);
        // If the cart becomes empty, reset the restaurantId
        if (items.isEmpty()) {
            this.restaurantId = 0;
        }
    }
    
    // NEW: Method to clear all items and reset the restaurantId
    public void clearCart() {
        items.clear();
        this.restaurantId = 0;
    }
    
    // Get all items in the cart
    public Map<Integer, CartItem> getItems() {
        return items;
    }

    // Calculate the total price of all items in the cart
    public double getTotal() {
        double total = 0;
        for (CartItem item : items.values()) {
            total += item.getPrice() * item.getQuantity();
        }
        return total;
    }
    
    // Getter for the restaurantId
    public int getRestaurantId() {
        return restaurantId;
    }
}
