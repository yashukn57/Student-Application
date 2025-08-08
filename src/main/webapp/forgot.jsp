<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>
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
    .failure {
        color: #ff6b6b;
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
    .reset-btn {
        background-color: #4f46e5;
        color: #fff;
        padding: 8px 16px;
        border: none;
        border-radius: 20px;
        cursor: pointer;
        transition: background-color 0.3s ease;
        text-decoration: none;
    }
    .reset-btn:hover {
        background-color: #6366f1;
    }
    .back-btn {
        font-size: 12px;
        color: #a5b4fc;
        text-decoration: none;
    }
    .back-btn:hover {
        text-decoration: underline;
    }
    .failure {
        color: #ff6b6b;
        font-size: 13px;
        margin-bottom: 8px;
        text-align: center;
    }
</style>
</head>
<body>
    <h1>Pentagon Space</h1>
    <h2>Reset your password here</h2>
    <% if(request.getAttribute("error")!=null){ %>
    <h3 class="failure"><%=request.getAttribute("error") %></h3>
    <% } %>
    <form action="reset" method="post">
        <label>Enter the Phone number:</label>
        <input type="tel" name="phone">
        <label>Enter the Mail ID:</label>
        <input type="email" name="mail">
        <label>Enter the password:</label>
        <input type="password" name="password">
        <label>Confirm the password:</label>
        <input type="password" name="confirmPassword">
        <div class="button-group">
            <input class="reset-btn" type="submit" value="Reset Password">
            <a class="back-btn" href="login.jsp">Back</a>
        </div>
    </form>
</body>
</html>
