<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*, model.Product, dao.ProductDAO"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>AmazonClone - Shop</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js" defer></script>
</head>
<body style="background-color: #f3f3f3;">

<header class="header">
    <a href="products" class="logo">Amazon<span>Clone</span></a>
    
    <form action="search" method="get" class="search-container" autocomplete="off">
        <input type="text" name="query" id="search-input" placeholder="Search for products..." 
               value="<%= request.getAttribute("searchTerm") != null ? request.getAttribute("searchTerm") : "" %>">
        <button type="submit" class="search-btn">🔍</button>
    </form>

    <div class="nav-links">
        <span style="font-size: 12px; color: #ccc;">Hello, <%= session.getAttribute("user") %></span>
        <a href="cart" style="position: relative;">View Cart</a>
        <a href="logout" style="color: #ff9900;">Logout</a>
    </div>
</header>

<main class="container">
    <% String msg = (String) session.getAttribute("message");
       if(msg != null) { %>
        <div style="color: #067D62; background: #e7f4f2; padding: 15px; border: 1px solid #067D62; margin: 20px 0; border-radius: 4px; font-weight: bold;"> 
            <%= msg %> 
        </div>
    <% session.removeAttribute("message"); } %>

    <%
        String searchTerm = (String) request.getAttribute("searchTerm");
        List<Product> searchResults = (List<Product>) request.getAttribute("products");

        if (searchTerm != null) { 
    %>
        <h2 style="margin: 20px 0;">Results for "<%= searchTerm %>"</h2>
        <div class="products">
            <% if(searchResults != null && !searchResults.isEmpty()) { 
                for(Product p : searchResults) { %>
                <div class="product-card">
                    <div class="img-container" style="height:180px; display:flex; align-items:center; justify-content:center;">
                        <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>" style="max-width:100%; max-height:100%; object-fit:contain;" onerror="this.src='https://via.placeholder.com/150'">
                    </div>
                    <h3><%= p.getName() %></h3>
                    <p style="font-size: 13px; color: #565959; margin-bottom: 10px; height: 32px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;">
                        <%= p.getDescription() %>
                    </p>
                    <div class="price-tag">₹<%= p.getPrice() %></div>
                    <form action="cart" method="post">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <input type="hidden" name="action" value="add">
                        <button type="submit" class="add-btn">Add to Cart</button>
                    </form>
                </div>
            <% } } else { %>
                <div style="text-align:center; padding:50px; background: white; width: 100%;">
                    <h3>No results found for "<%= searchTerm %>".</h3>
                    <a href="products" style="color: #007185; text-decoration: none;">Back to home</a>
                </div>
            <% } %>
        </div>

    <% } else { 
            String[] categories = {"Laptop", "Smartphone", "Headphone", "Smartwatch", "Tablet"};
            for(String cat : categories) {
                List<Product> catList = ProductDAO.getProductsByCategory(cat);
                if(catList != null && !catList.isEmpty()) {
    %>
        <section class="category-section">
            <h2 class="category-title"><%= cat %>s</h2>
            <div class="products-row">
                <% for(Product p : catList) { %>
                    <div class="product-card">
                        <div class="img-container" style="height:150px; display:flex; align-items:center; justify-content:center;">
                            <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>" style="max-width:100%; max-height:100%; object-fit:contain;" onerror="this.src='https://via.placeholder.com/150'">
                        </div>
                        <h3><%= p.getName() %></h3>
                        <p style="font-size: 12px; color: #565959; margin-bottom: 10px; height: 30px; overflow: hidden;">
                            <%= p.getDescription() %>
                        </p>
                        <div class="price-tag">₹<%= p.getPrice() %></div>
                        <form action="cart" method="post">
                            <input type="hidden" name="productId" value="<%= p.getId() %>">
                            <input type="hidden" name="action" value="add">
                            <button type="submit" class="add-btn">Add to Cart</button>
                        </form>
                    </div>
                <% } %>
            </div>
        </section>
    <% } } } %>
</main>
</body>
</html>