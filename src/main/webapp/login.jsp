<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        background: #1d203f;
        background: radial-gradient(circle at top left, #1d203f, #0f1129);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #fff;
    }
    h1 {
        margin: 0 0 8px;
        font-size: 26px;
        color: #ffffff;
    }
    h2 {
        margin: 0 0 16px;
        font-size: 18px;
        color: #a5b4fc;
    }
    .success {
        color: green;
        font-size: 14px;
        margin-bottom: 10px;
        text-align: center;
    }
    form {
        background-color: rgba(0, 0, 0, 0.4);
        backdrop-filter: blur(10px);
        border-radius: 12px;
        padding: 30px 40px;
        width: 300px;
        display: flex;
        flex-direction: column;
        box-shadow: 0 4px 20px rgba(0,0,0,0.6);
    }
    form label {
        font-size: 12px;
        color: #b0b3d6;
        margin-bottom: 4px;
    }
    form input[type="text"],
    form input[type="tel"],
    form input[type="email"],
    form input[type="password"],
    form input[type="date"],
    form select {
        margin-bottom: 15px;
        padding: 8px 12px;
        border: none;
        border-radius: 6px;
        background-color: rgba(255, 255, 255, 0.1);
        color: #fff;
        outline: none;
    }
    .button-group {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 10px;
    }
    .button-group .login-btn {
        background-color: #4f46e5;
        color: #fff;
        padding: 8px 16px;
        border: none;
        border-radius: 20px;
        cursor: pointer;
        transition: background-color 0.3s ease;
        text-decoration: none;
    }
    .button-group .login-btn:hover {
        background-color: #6366f1;
    }
    .button-group .forgot-link {
        font-size: 12px;
        color: #a5b4fc;
        text-decoration: none;
    }
    .button-group .forgot-link:hover {
        text-decoration: underline;
    }
    .signup-link {
        margin-top: 10px;
        font-size: 12px;
        text-align: center;
    }
    .signup-link a {
        color: #a5b4fc;
        text-decoration: none;
    }
    .signup-link a:hover {
        text-decoration: underline;
    }
    .fail {
        color: red;
        font-size: 13px;
        margin-bottom: 8px;
        text-align: center;
    }
</style>
</head>
<body>
    <h1>Pentagon Space</h1>
    <h2>Login</h2>
    <% if(request.getAttribute("success")!=null) { %>
        <h3 class="success"><%=request.getAttribute("success") %></h3>
    <% } %>
    <% if(request.getAttribute("err")!=null){ %>
    <h3 class="fail"><%=request.getAttribute("err") %></h3>
    <% } %>
    <form action="login" method="post">
        <label>Enter your mail ID:</label>
        <input type="email" name="mail">
        <label>Enter the password:</label>
        <input type="password" name="password">
        <div class="button-group">
            <input type="submit" value="Login" class="login-btn">
            <a href="forgot.jsp" class="forgot-link">Forgot password?</a>
        </div>
        <div class="signup-link">
            Don't have an account? <a href="register.jsp">Signup</a>
        </div>
    </form>
</body>
</html>
