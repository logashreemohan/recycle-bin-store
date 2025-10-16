package com.recycle.servlet;

/**
 * Represents a recyclable item with its name and correct category
 */
public class Item {
    private String name;
    private String category;
    private String description;

    public Item(String name, String category, String description) {
        this.name = name;
        this.category = category;
        this.description = description;
    }

    public Item(String name, String category) {
        this.name = name;
        this.category = category;
        this.description = "";
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Item{" +
                "name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}
