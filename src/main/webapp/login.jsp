<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>AmazonClone Sign-In</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
</head>
<body>

<header class="header">
    <a href="index.jsp" class="logo">Amazon<span>Clone</span></a>
</header>

<div class="auth-wrapper">
    <div class="form-box">
        <h2>Sign-In</h2>
        
        <%-- Displays error if LoginServlet returns false --%>
        <% if(request.getAttribute("error") != null) { %>
            <div style="color: #c40000; font-size: 13px; margin-bottom: 10px; border: 1px solid #c40000; padding: 8px; border-radius: 4px; background: #fffafa;">
                ⚠️ <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="login" method="post" onsubmit="return validateForm('login')">
            <label for="email">Email</label>
            <input type="email" name="email" id="email" required placeholder="Enter your email">
            
            <label for="password">Password</label>
            <input type="password" name="password" id="password" required placeholder="Enter your password">
            <br><br>
            
            <div class="show-password-container">
                <input type="checkbox" id="showPass" onclick="togglePassword('password')">
                <label for="showPass">Show Password</label>
            </div>
            
            <button type="submit" class="add-btn">Continue</button>
        </form>
        
        <p style="font-size: 12px; margin-top: 15px; color: #565959;">
            By continuing, you agree to AmazonClone's Conditions of Use and Privacy Notice.
        </p>
        
        <div style="margin-top: 25px; text-align: center; border-top: 1px solid #ddd; padding-top: 20px;">
            <p style="font-size: 12px; color: #777; margin-bottom: 10px;">New to AmazonClone?</p>
            <a href="register.jsp" style="text-decoration: none;">
                <button type="button" style="width: 100%; padding: 8px; background: #eff1f3; border: 1px solid #adb1b8; border-radius: 3px; cursor: pointer; font-size: 13px;">
                    Create your AmazonClone account
                </button>
            </a>
        </div>
    </div>
</div>

<div id="toast"></div>

</body>
</html>