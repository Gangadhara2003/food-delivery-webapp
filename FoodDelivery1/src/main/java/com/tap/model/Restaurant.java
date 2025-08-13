package com.tap.model;

public class Restaurant {
    private int restaurantId;
    private String name;
    private String description;
    private String eta;
    private double rating;
    private String imageUrl;
    private String ownerName; // Field to hold the owner's name

    public Restaurant() {}

    public Restaurant(int restaurantId, String name, String description, String eta, double rating, String imageUrl) {
        this.restaurantId = restaurantId;
        this.name = name;
        this.description = description;
        this.eta = eta;
        this.rating = rating;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters for all fields
    public int getRestaurantId() { return restaurantId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getEta() { return eta; }
    public void setEta(String eta) { this.eta = eta; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
}
