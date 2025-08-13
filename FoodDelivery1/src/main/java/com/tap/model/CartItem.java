package com.tap.model;

public class CartItem extends MenuItem {
    private int quantity;

    public CartItem(MenuItem menuItem) {
        super(menuItem.getMenuItemId(), menuItem.getRestaurantId(), menuItem.getName(), menuItem.getDescription(), menuItem.getPrice(), menuItem.isVeg());
        this.quantity = 1; // Default quantity is 1 when first added
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    
    public void incrementQuantity() {
        this.quantity++;
    }

    public void decrementQuantity() {
        if (this.quantity > 0) {
            this.quantity--;
        }
    }
}
