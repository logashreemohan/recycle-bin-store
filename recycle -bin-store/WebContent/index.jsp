<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.recycle.servlet.Item" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>♻️ Recycle Bin Sorter</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>♻️ Recycle Bin Sorter</h1>
            <p class="subtitle">Learn to sort waste into the correct recycling category!</p>
        </header>

        <main>
            <section class="info-section">
                <h2>📦 Recycling Categories</h2>
                <div class="categories">
                    <div class="category-card plastic">
                        <h3>🧴 Plastic</h3>
                        <p>Bottles, containers, packaging</p>
                    </div>
                    <div class="category-card metal">
                        <h3>🥫 Metal</h3>
                        <p>Cans, foil, metal containers</p>
                    </div>
                    <div class="category-card paper">
                        <h3>📄 Paper</h3>
                        <p>Newspapers, cardboard, office paper</p>
                    </div>
                    <div class="category-card glass">
                        <h3>🍾 Glass</h3>
                        <p>Bottles, jars</p>
                    </div>
                    <div class="category-card organic">
                        <h3>🍎 Organic</h3>
                        <p>Food waste, yard waste</p>
                    </div>
                </div>
            </section>

            <section class="sorting-section">
                <h2>🎯 Sort an Item</h2>
                <form action="SorterServlet" method="post">
                    <div class="form-group">
                        <label for="itemName">Select an item to sort:</label>
                        <select name="itemName" id="itemName" required>
                            <option value="">-- Choose an item --</option>
                            <%
                                List<Item> items = (List<Item>) request.getAttribute("items");
                                if (items != null) {
                                    for (Item item : items) {
                            %>
                            <option value="<%= item.getName() %>"><%= item.getName() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Which recycling bin does it belong to?</label>
                        <div class="radio-group">
                            <label class="radio-label">
                                <input type="radio" name="category" value="Plastic" required>
                                <span>🧴 Plastic</span>
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="category" value="Metal" required>
                                <span>🥫 Metal</span>
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="category" value="Paper" required>
                                <span>📄 Paper</span>
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="category" value="Glass" required>
                                <span>🍾 Glass</span>
                            </label>
                            <label class="radio-label">
                                <input type="radio" name="category" value="Organic" required>
                                <span>🍎 Organic</span>
                            </label>
                        </div>
                    </div>

                    <button type="submit" class="submit-btn">Check Answer ✓</button>
                </form>
            </section>

            <section class="tips-section">
                <h3>💡 Recycling Tips</h3>
                <ul>
                    <li>Always rinse containers before recycling</li>
                    <li>Remove caps and lids from bottles</li>
                    <li>Flatten cardboard boxes to save space</li>
                    <li>Check local recycling guidelines</li>
                    <li>When in doubt, throw it out (don't contaminate recycling)</li>
                </ul>
            </section>
        </main>

        <footer>
            <p>🌍 Help save the planet, one item at a time! | Built with Java & JSP</p>
        </footer>
    </div>

    <script>
        // Add simple interaction
        document.getElementById('itemName').addEventListener('change', function() {
            const radioInputs = document.querySelectorAll('input[name="category"]');
            radioInputs.forEach(input => input.checked = false);
        });
    </script>
</body>
</html>
