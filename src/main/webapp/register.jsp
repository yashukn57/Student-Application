<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
<style type="text/css">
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
        margin: 0 0 6px;
        font-size: 22px;
        color: #ffffff;
    }
    h2 {
        margin: 0 0 12px;
        font-size: 16px;
        color: #a5b4fc;
    }
    .failure {
        color: #ff6b6b;
        font-size: 13px;
        margin-bottom: 8px;
        text-align: center;
    }
    form {
        background-color: rgba(0, 0, 0, 0.4);
        backdrop-filter: blur(10px);
        border-radius: 10px;
        padding: 25px 30px;
        width: 280px;
        display: flex;
        flex-direction: column;
        box-shadow: 0 4px 16px rgba(0,0,0,0.6);
    }
    form label {
        font-size: 11px;
        color: #b0b3d6;
        margin-bottom: 3px;
    }
    form input[type="text"],
    form input[type="tel"],
    form input[type="email"],
    form input[type="password"],
    form input[type="date"],
    form select {
        margin-bottom: 12px;
        padding: 6px 10px;
        border: none;
        border-radius: 5px;
        background-color: rgba(255, 255, 255, 0.1);
        color: #fff;
        outline: none;
        font-size: 12px;
    }
    form input[type="submit"] {
        background-color: #4f46e5;
        color: #fff;
        padding: 8px;
        border: none;
        border-radius: 18px;
        cursor: pointer;
        margin-top: 6px;
        font-size: 13px;
        transition: background-color 0.3s ease;
    }
    form input[type="submit"]:hover {
        background-color: #6366f1;
    }
    .login-a {
        margin-top: 8px;
        font-size: 11px;
        text-align: center;
    }
    .login-a a {
        color: #a5b4fc;
        text-decoration: none;
    }
    .login-a a:hover {
        text-decoration: underline;
    }
    form select {
        appearance: none;            
        -webkit-appearance: none;
        -moz-appearance: none;
    }
    form select option {
        background-color: #2a2e45;  
        color: #fff;
    }
</style>
</head>
<body>
    <h1>Pentagon Space</h1>
    <h2>Student Registration</h2>
    <% if(request.getAttribute("error")!=null){ %>
    <h3 class="failure"><%=request.getAttribute("error") %></h3>
    <% } %>
    <form action="register" method="post">
        <label>Enter the Name:</label>
        <input type="text" name="name">
        <label>Enter the Phone:</label>
        <input type="tel" name="phone">
        <label>Enter the E-mail:</label>
        <input type="email" name="mail">
        <label>Enter the Branch:</label>
        <select name="branch" required>
            <option value=" ">--Select the Branch--</option>
            <option value="cse">CSE</option>
            <option value="ise">ISE</option>
            <option value="ece">ECE</option>
            <option value="civil">CIVIL</option>
            <option value="mech">MECH</option>
            <option value="eee">EEE</option>
        </select>
        <label>Enter the Location:</label>
        <input type="text" name="loc">
        <label>Enter the Password:</label>
        <input type="password" name="password">
        <label>Enter the Confirm Password:</label>
        <input type="password" name="confirm">
        <input type="submit" value="Create account">
        <div class="login-a">
            Already have an account? <a href="login.jsp">Login</a>
        </div>
    </form>
</body>
</html>
