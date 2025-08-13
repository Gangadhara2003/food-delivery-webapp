package com.tap.model;

public class MenuItem {
	private int menuItemId; 
	private int restaurantId;
	private String name;
	private String description;
	private double price;
	private boolean isVeg;

	public MenuItem() {}

	public MenuItem(int menuItemId, int restaurantId, String name, String description, double price, boolean isVeg) {
		this.menuItemId = menuItemId;
		this.restaurantId = restaurantId;
		this.name = name;
		this.description = description;
		this.price = price;
		this.isVeg = isVeg;
	}

	// Getters and Setters
	public int getMenuItemId() { return menuItemId; }
	public void setMenuItemId(int menuItemId) { this.menuItemId = menuItemId; }
	public int getRestaurantId() { return restaurantId; }
	public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
	public String getName() { return name; }
	public void setName(String name) { this.name = name; }
	public String getDescription() { return description; }
	public void setDescription(String description) { this.description = description; }
	public double getPrice() { return price; }
	public void setPrice(double price) { this.price = price; }
	public boolean isVeg() { return isVeg; }
	public void setVeg(boolean isVeg) { this.isVeg = isVeg; }
}
