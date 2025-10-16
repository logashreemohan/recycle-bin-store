package com.recycle.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet for handling recycle bin sorting logic
 */
public class SorterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private List<Item> items;

    @Override
    public void init() throws ServletException {
        // Initialize the list of recyclable items
        items = new ArrayList<>();
        items.add(new Item("Plastic Bottle", "Plastic", "Clean and dry plastic bottles"));
        items.add(new Item("Aluminum Can", "Metal", "Soda and beverage cans"));
        items.add(new Item("Newspaper", "Paper", "Old newspapers and magazines"));
        items.add(new Item("Glass Jar", "Glass", "Clean glass jars and bottles"));
        items.add(new Item("Cardboard Box", "Paper", "Flattened cardboard boxes"));
        items.add(new Item("Food Scraps", "Organic", "Fruit and vegetable waste"));
        items.add(new Item("Steel Can", "Metal", "Tin cans and steel containers"));
        items.add(new Item("Plastic Container", "Plastic", "Food storage containers"));
        items.add(new Item("Office Paper", "Paper", "White and colored paper"));
        items.add(new Item("Wine Bottle", "Glass", "Empty glass bottles"));
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to the main page
        request.setAttribute("items", items);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String itemName = request.getParameter("itemName");
        String selectedCategory = request.getParameter("category");

        // Find the correct item
        Item selectedItem = null;
        for (Item item : items) {
            if (item.getName().equals(itemName)) {
                selectedItem = item;
                break;
            }
        }

        boolean isCorrect = false;
        String message = "";

        if (selectedItem != null) {
            isCorrect = selectedItem.getCategory().equalsIgnoreCase(selectedCategory);
            
            if (isCorrect) {
                message = "✅ Correct! " + itemName + " belongs to " + selectedItem.getCategory() + " recycling.";
            } else {
                message = "❌ Incorrect! " + itemName + " should go in " + selectedItem.getCategory() + 
                         " recycling, not " + selectedCategory + ".";
            }
        } else {
            message = "Item not found!";
        }

        // Set attributes for result page
        request.setAttribute("isCorrect", isCorrect);
        request.setAttribute("message", message);
        request.setAttribute("itemName", itemName);
        request.setAttribute("correctCategory", selectedItem != null ? selectedItem.getCategory() : "Unknown");
        request.setAttribute("selectedCategory", selectedCategory);

        // Forward to result page
        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
