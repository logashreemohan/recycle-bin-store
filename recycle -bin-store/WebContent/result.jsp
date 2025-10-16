<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>♻️ Result - Recycle Bin Sorter</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>♻️ Recycle Bin Sorter</h1>
            <p class="subtitle">Sorting Result</p>
        </header>

        <main>
            <section class="result-section">
                <%
                    Boolean isCorrect = (Boolean) request.getAttribute("isCorrect");
                    String message = (String) request.getAttribute("message");
                    String itemName = (String) request.getAttribute("itemName");
                    String correctCategory = (String) request.getAttribute("correctCategory");
                    String selectedCategory = (String) request.getAttribute("selectedCategory");
                    
                    String resultClass = (isCorrect != null && isCorrect) ? "result-correct" : "result-incorrect";
                %>
                
                <div class="result-box <%= resultClass %>">
                    <h2><%= message %></h2>
                    
                    <div class="result-details">
                        <p><strong>Item:</strong> <%= itemName %></p>
                        <p><strong>You selected:</strong> <%= selectedCategory %></p>
                        <p><strong>Correct category:</strong> <%= correctCategory %></p>
                    </div>

                    <% if (isCorrect != null && isCorrect) { %>
                        <div class="celebration">
                            <p>🎉 Great job! You're helping the environment!</p>
                        </div>
                    <% } else { %>
                        <div class="encouragement">
                            <p>💪 Don't worry! Keep learning and you'll get better at sorting!</p>
                        </div>
                    <% } %>
                </div>

                <div class="action-buttons">
                    <a href="SorterServlet" class="btn btn-primary">Try Another Item</a>
                    <a href="index.jsp" class="btn btn-secondary">Back to Home</a>
                </div>
            </section>

            <section class="educational-section">
                <h3>📚 Learn More About <%= correctCategory %> Recycling</h3>
                <div class="info-box">
                    <%
                        if ("Plastic".equals(correctCategory)) {
                    %>
                        <p>Plastic items should be clean and dry. Look for recycling symbols #1-7. Most communities accept bottles and containers.</p>
                    <%
                        } else if ("Metal".equals(correctCategory)) {
                    %>
                        <p>Metal cans are infinitely recyclable! Rinse them out and remove labels if possible. Steel and aluminum are both valuable recyclables.</p>
                    <%
                        } else if ("Paper".equals(correctCategory)) {
                    %>
                        <p>Paper products are great for recycling! Keep them dry and remove any plastic windows or tape. Flatten boxes to save space.</p>
                    <%
                        } else if ("Glass".equals(correctCategory)) {
                    %>
                        <p>Glass can be recycled endlessly without loss of quality. Remove caps and lids, and rinse containers before recycling.</p>
                    <%
                        } else if ("Organic".equals(correctCategory)) {
                    %>
                        <p>Organic waste can be composted to create nutrient-rich soil. This includes food scraps, yard waste, and plant materials.</p>
                    <%
                        }
                    %>
                </div>
            </section>
        </main>

        <footer>
            <p>🌍 Help save the planet, one item at a time! | Built with Java & JSP</p>
        </footer>
    </div>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>♻️ Result - Recycle Bin Sorter</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>♻️ Recycle Bin Sorter</h1>
            <p class="subtitle">Sorting Result</p>
        </header>

        <main>
            <section class="result-section">
                <%
                    Boolean isCorrect = (Boolean) request.getAttribute("isCorrect");
                    String message = (String) request.getAttribute("message");
                    String itemName = (String) request.getAttribute("itemName");
                    String correctCategory = (String) request.getAttribute("correctCategory");
                    String selectedCategory = (String) request.getAttribute("selectedCategory");
                    
                    String resultClass = (isCorrect != null && isCorrect) ? "result-correct" : "result-incorrect";
                %>
                
                <div class="result-box <%= resultClass %>">
                    <h2><%= message %></h2>
                    
                    <div class="result-details">
                        <p><strong>Item:</strong> <%= itemName %></p>
                        <p><strong>You selected:</strong> <%= selectedCategory %></p>
                        <p><strong>Correct category:</strong> <%= correctCategory %></p>
                    </div>

                    <% if (isCorrect != null && isCorrect) { %>
                        <div class="celebration">
                            <p>🎉 Great job! You're helping the environment!</p>
                        </div>
                    <% } else { %>
                        <div class="encouragement">
                            <p>💪 Don't worry! Keep learning and you'll get better at sorting!</p>
                        </div>
                    <% } %>
                </div>

                <div class="action-buttons">
                    <a href="SorterServlet" class="btn btn-primary">Try Another Item</a>
                    <a href="index.jsp" class="btn btn-secondary">Back to Home</a>
                </div>
            </section>

            <section class="educational-section">
                <h3>📚 Learn More About <%= correctCategory %> Recycling</h3>
                <div class="info-box">
                    <%
                        if ("Plastic".equals(correctCategory)) {
                    %>
                        <p>Plastic items should be clean and dry. Look for recycling symbols #1-7. Most communities accept bottles and containers.</p>
                    <%
                        } else if ("Metal".equals(correctCategory)) {
                    %>
                        <p>Metal cans are infinitely recyclable! Rinse them out and remove labels if possible. Steel and aluminum are both valuable recyclables.</p>
                    <%
                        } else if ("Paper".equals(correctCategory)) {
                    %>
                        <p>Paper products are great for recycling! Keep them dry and remove any plastic windows or tape. Flatten boxes to save space.</p>
                    <%
                        } else if ("Glass".equals(correctCategory)) {
                    %>
                        <p>Glass can be recycled endlessly without loss of quality. Remove caps and lids, and rinse containers before recycling.</p>
                    <%
                        } else if ("Organic".equals(correctCategory)) {
                    %>
                        <p>Organic waste can be composted to create nutrient-rich soil. This includes food scraps, yard waste, and plant materials.</p>
                    <%
                        }
                    %>
                </div>
            </section>
        </main>

        <footer>
            <p>🌍 Help save the planet, one item at a time! | Built with Java & JSP</p>
        </footer>
    </div>
</body>
</html>
