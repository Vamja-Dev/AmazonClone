<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>AmazonClone - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        /* Signature Amazon Overlapping Layout */
        .hero-section {
            background: linear-gradient(to bottom, rgba(0,0,0,0), #eaeded), 
                        url('https://images-eu.ssl-images-amazon.com/images/G/31/events/GWI/PC_Hero_2x._CB582570000_.jpg');
            background-size: cover;
            background-position: center;
            height: 450px;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding-top: 40px;
        }
        
        .welcome-text h2 {
            font-size: 3rem;
            font-weight: 800;
            color: #131921;
            text-shadow: 0 2px 4px rgba(255,255,255,0.8);
            margin-bottom: 5px;
        }

        .welcome-text p {
            font-size: 1.3rem;
            color: #232f3e;
            font-weight: 500;
        }

        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            width: 95%;
            margin: -180px auto 50px auto; /* Overlaps the hero banner */
            position: relative;
            z-index: 10;
        }

        .promo-card {
            background: white;
            padding: 20px;
            border-radius: 2px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
        }

        .promo-card h3 {
            font-size: 1.4rem;
            margin-bottom: 15px;
            color: #0f1111;
        }

        .promo-card img {
            width: 100%;
            height: 280px;
            object-fit: contain; /* Keeps Amazon images perfectly proportioned */
            margin-bottom: 15px;
        }

        .promo-card .shop-link {
            margin-top: auto;
            color: #007185;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .promo-card .shop-link:hover {
            color: #c7511f;
            text-decoration: underline;
        }
    </style>
</head>
<body style="background-color: #eaeded; margin: 0;">

<header class="header">
    <a href="index.jsp" class="logo">Amazon<span>Clone</span></a>

    <form action="search" method="get" class="search-container">
        <input type="text" name="query" placeholder="Search for products...">
        <button type="submit" class="search-btn">🔍</button>
    </form>

    <nav class="nav-links">
        <% if (session.getAttribute("user") == null) { %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        <% } else { %>
            <span style="color:white; font-size:12px;">Hello, <%= session.getAttribute("user") %></span>
            <a href="logout" style="color:#ff9900;">Logout</a>
        <% } %>
        <a href="cart">Cart</a>
    </nav>
</header>

<main>
    <section class="hero-section">
        <div class="welcome-text" style="text-align: center;">
            <h2>Welcome to AmazonClone</h2>
            <p>Shop the best products at amazing prices!</p>
        </div>
    </section>

    <div class="category-grid">
        
        <div class="promo-card">
            <h3>Latest Electronics</h3>
            <img src="https://m.media-amazon.com/images/I/61Sok9EsgjL._SX679_.jpg" alt="Electronics">
            <div class="price-tag" style="color: #B12704; font-weight: bold; margin-bottom: 10px;">Starting @ ₹999.00</div>
            <a href="products" class="shop-link">Shop all electronics</a>
        </div>

        <div class="promo-card">
            <h3>New Home Essentials</h3>
            <img src="https://m.media-amazon.com/images/I/611JQD3ITkL._SX679_.jpg" alt="Smartphones">
            <div class="price-tag" style="color: #B12704; font-weight: bold; margin-bottom: 10px;">New Launch</div>
            <a href="products" class="shop-link">See more essentials</a>
        </div>
        
        <div class="promo-card">
            <h3>Fashion Deals</h3>
            <img src="https://m.media-amazon.com/images/I/61-CyBQBxmL._SY879_.jpg" alt="Fashion">
            <div class="price-tag" style="color: #B12704; font-weight: bold; margin-bottom: 10px;">Up to 50% Off</div>
            <a href="products" class="shop-link">Discover fashion</a>
        </div>
        
    </div>
</main>

<footer style="background-color: #232f3e; color: white; padding: 40px 0; text-align: center; margin-top: 50px;">
    &copy; 2026 AmazonClone. All rights reserved.
</footer>

</body>
</html>