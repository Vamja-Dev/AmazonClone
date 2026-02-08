<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account - AmazonClone</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
</head>
<body>

<header class="header">
    <a href="index.jsp" class="logo">Amazon<span>Clone</span></a>
</header>

<div class="auth-wrapper">
    <div class="form-box">
        <h2>Create account</h2>
        
        <form action="register" method="post" onsubmit="return validateForm('register')">
            <label for="name">Your name</label>
            <input type="text" name="name" id="name" placeholder="First and last name" required>
            
            <label for="email">Email</label>
            <input type="email" name="email" id="email" placeholder="example@gmail.com" required>
            
            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="At least 6 characters" required><br><br>
            
            <div class="show-password-container">
                <input type="checkbox" id="showPassReg" onclick="togglePassword('password')">
                <label for="showPassReg">Show Password</label>
            </div>
            
            <button type="submit" class="add-btn">Create your account</button>
        </form>
        
        <p style="font-size: 12px; margin-top: 15px; color: #111;">
            By creating an account, you agree to AmazonClone's Conditions of Use.
        </p>
        
        <hr style="margin-top: 25px; border: 0; border-top: 1px solid #eee;">
        
        <p style="font-size: 13px; margin-top: 20px; text-align: center;">
            Already have an account? 
            <a href="login.jsp" style="color: #0066c0; text-decoration: none; font-weight: 600;">Sign-In &#9656;</a>
        </p>
    </div>
</div> 

<div id="toast"></div>

</body>
</html>