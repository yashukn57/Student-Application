
<%@page import="in.pentagon.studentapp.dto.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Page</title>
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
    .err {
        color: red;
        font-size: 13px;
        margin-bottom: 8px;
        text-align: center;
    }
    form {
        background-color: rgba(0, 0, 0, 0.4);
        backdrop-filter: blur(10px);
        border-radius: 10px;
        padding: 35px 45px;
        width: 280px;
        display: flex;
        flex-direction: column;
        box-shadow: 0 4px 16px rgba(0,0,0,0.6);
    }
    form label {
        font-size: 12px;
        color: #b0b3d6;
        margin-bottom: 3px;
    }
    form input[type="text"],
    form input[type="tel"],
    form input[type="email"],
    form input[type="password"],
    form input[type="date"],
    form select {
        margin-bottom: 14px;
        padding: 9px 13px;
        border: none;
        border-radius: 5px;
        background-color: rgba(255, 255, 255, 0.1);
        color: #fff;
        outline: none;
        font-size: 12px;
    }
    form input[type="submit"],
    .back-btn {
        background-color: #4f46e5;
        color: #fff;
        padding: 8px 28px;
        border: none;
        border-radius: 18px;
        cursor: pointer;
        margin-top: 6px;
        font-size: 13px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        transition: background-color 0.3s ease;
    }
    form input[type="submit"]:hover,
    .back-btn:hover {
        background-color: #6366f1;
    }
    .login-a {
        margin-top: 8px;
        font-size: 11px;
        text-align: center;
        display: flex;
        justify-content: center;
        gap: 25px;
    }
    .login-a a {
        color: #fff;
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
<%if(session.getAttribute("student")!=null){ %>
<%Student s=(Student)session.getAttribute("student"); %>
    <h1>Pentagon Space</h1>
    <h2>Update Account</h2>
    <form action="update" method="post">
        <label>Enter the Name:</label>
        <input type="text" name="name" value="<%=s.getName()%>">
        <label>Enter the Phone:</label>
        <input type="tel" name="phone" value="<%=s.getPhone()%>">
        <label>Enter the E-mail:</label>
        <input type="email" name="mail" value="<%=s.getMail()%>">
        <label>Enter the Branch:</label>
        <select name="branch" required>
        <option value="">--Select the Branch--</option>
        <option value="cse" <%= "cse".equals(s.getBranch()) ? "selected" : "" %>>CSE</option>
        <option value="ise" <%= "ise".equals(s.getBranch()) ? "selected" : "" %>>ISE</option>
        <option value="ece" <%= "ece".equals(s.getBranch()) ? "selected" : "" %>>ECE</option>
        <option value="civil" <%= "civil".equals(s.getBranch()) ? "selected" : "" %>>CIVIL</option>
        <option value="mech" <%= "mech".equals(s.getBranch()) ? "selected" : "" %>>MECH</option>
        <option value="eee" <%= "eee".equals(s.getBranch()) ? "selected" : "" %>>EEE</option>
        </select> 
        <label>Enter the Location:</label>
        <input type="text" name="loc" value="<%=s.getLoc()%>">
        <div class="login-a">
            <input type="submit" value="Update account">
            <a class="back-btn" href="dashboard.jsp">Back</a>
        </div>
    </form>
    <%} else {
  request.setAttribute("err", "Session expired!");  
  RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
  rd.forward(request, response);
  } %>
</body>
</html>