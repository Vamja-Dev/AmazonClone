<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.*, model.Product, dao.CartDAO"%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart - AmazonClone</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #eaeded;">

<header class="header">
    <a href="products" class="logo">Amazon<span>Clone</span></a>
    <div class="nav-links">
        <a href="products">Continue Shopping</a>
        <a href="logout" style="color: #ff9900;">Logout</a>
    </div>
</header>

<main class="container" style="display: flex; gap: 20px; margin-top: 20px; align-items: flex-start;">
    <%-- Left Side: Items --%>
    <div style="flex: 3; background: white; padding: 25px; border-radius: 4px;">
        <h1 style="border-bottom: 1px solid #ddd; padding-bottom: 10px; margin-bottom: 20px; font-size: 28px;">Shopping Cart</h1>
        
        <% 
            String email = (String) session.getAttribute("user");
            List<Product> items = CartDAO.getCartItems(email);
            double grandTotal = 0;
            int totalQty = 0;

            if (items == null || items.isEmpty()) { 
        %>
            <div style="text-align: center; padding: 60px 0;">
                <h2 style="color: #565959;">Your AmazonClone cart is empty.</h2>
                <p style="margin-top: 10px;"><a href="products" style="color: #007185; text-decoration: none;">Shop today's deals</a></p>
            </div>
        <% } else { 
            for (Product p : items) { 
                double rowTotal = p.getPrice() * p.getQuantity();
                grandTotal += rowTotal;
                totalQty += p.getQuantity();
        %>
            <div style="display: flex; padding: 20px 0; border-bottom: 1px solid #eee; align-items: center; gap: 20px;">
                <div style="width: 150px; height: 150px; flex-shrink: 0;">
                    <img src="<%= p.getImageUrl() %>" style="width:100%; height:100%; object-fit:contain;" onerror="this.src='https://via.placeholder.com/150'">
                </div>
                <div style="flex: 1;">
                    <h3 style="font-size: 18px; color: #007185;"><%= p.getName() %></h3>
                    <p style="color: #007600; font-size: 12px; margin-top: 5px;">In Stock</p>
                    
                    <div style="margin-top: 15px; display: flex; align-items: center; gap: 15px;">
                        <form action="cart" method="post" style="display:flex; align-items:center; border: 1px solid #D5D9D9; border-radius: 8px; background: #F0F2F2; box-shadow: 0 2px 5px rgba(213,217,217,.5);">
                            <input type="hidden" name="productId" value="<%= p.getId() %>">
                            <input type="hidden" name="action" value="update">
                            <button name="change" value="minus" style="border:none; background:none; cursor:pointer; padding: 5px 12px; font-size: 16px;">-</button>
                            <span style="background: white; padding: 5px 15px; font-weight: bold; border-left: 1px solid #D5D9D9; border-right: 1px solid #D5D9D9;"><%= p.getQuantity() %></span>
                            <button name="change" value="plus" style="border:none; background:none; cursor:pointer; padding: 5px 12px; font-size: 16px;">+</button>
                        </form>
                        <form action="cart" method="post">
                            <input type="hidden" name="productId" value="<%= p.getId() %>">
                            <input type="hidden" name="action" value="remove">
                            <button type="submit" style="color: #007185; background:none; border:none; cursor:pointer; font-size: 12px;">Delete</button>
                        </form>
                    </div>
                </div>
                <div style="font-weight: bold; font-size: 20px; text-align: right;">₹<%= rowTotal %></div>
            </div>
        <% } } %>
    </div>

    <%-- Right Side: Subtotal Box --%>
    <% if (items != null && !items.isEmpty()) { %>
    <div style="flex: 1; background: white; padding: 20px; border-radius: 4px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 80px;">
        <p style="font-size: 18px; margin-bottom: 20px;">
            Subtotal (<%= totalQty %> items): <strong style="font-size: 22px;">₹<%= grandTotal %></strong>
        </p>
        <div style="margin-bottom: 25px; font-size: 14px;">
            <input type="checkbox" id="gift"> <label for="gift">This order contains a gift</label>
        </div>
        <button class="add-btn" style="background: #ffd814; border-color: #fcd200; width: 100%; border-radius: 20px; padding: 10px; font-size: 14px;">Proceed to Checkout</button>
    </div>
    <% } %>
</main>
</body>
</html>