<%@page import="in.pentagon.studentapp.dto.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      background: #1d203f;
      background: radial-gradient(circle at top left, #1d203f, #0f1129);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      color: #fff;
    }
    header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background: rgba(0, 0, 0, 0.4);
      backdrop-filter: blur(6px);
      color: #fff;
      padding: 10px 20px;
    }
    header h3 {
      margin: 0;
    }
    header .nav-right a, .back-btn {
      color: #a5b4fc;
      margin-left: 15px;
      text-decoration: none;
      font-size: 14px;
    }
    .back-btn {
      padding: 5px 12px;
      background-color: #ef4444;
      border-radius: 4px;
      font-size: 13px;
    }
    main {
      padding: 30px 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
    }
    h1 {
      margin-bottom: 20px;
      font-size: 26px;
    }
    .view-data {
      background: rgba(0, 0, 0, 0.4);
      backdrop-filter: blur(8px);
      border-radius: 10px;
      padding: 20px 30px;
      width: 90%;
      max-width: 800px;
      margin-bottom: 30px;
    }
    .view-data h2 {
      margin-top: 0;
      margin-bottom: 15px;
      color: #a5b4fc;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-bottom: 30px;
    }
    table th, table td {
      padding: 10px 12px;
      text-align: left;
      border-bottom: 1px solid #333;
      font-size: 13px;
    }
    table th {
      background-color: rgba(255, 255, 255, 0.05);
    }
    .search-bar {
      background: rgba(0, 0, 0, 0.4);
      backdrop-filter: blur(8px);
      border-radius: 10px;
      padding: 20px 30px;
      width: 90%;
      max-width: 800px;
    }
    .search-bar h2 {
      margin-top: 0;
      margin-bottom: 15px;
      color: #a5b4fc;
    }
    .search-bar input[type="text"] {
      padding: 8px 12px;
      width: 60%;
      max-width: 300px;
      border: none;
      border-radius: 5px;
      background-color: rgba(255, 255, 255, 0.1);
      color: #fff;
      outline: none;
      margin-right: 8px;
    }
    .search-bar button {
      padding: 8px 16px;
      border: none;
      background-color: #4f46e5;
      color: #fff;
      cursor: pointer;
      border-radius: 20px;
      transition: background-color 0.3s ease;
    }
    .search-bar button:hover {
      background-color: #6366f1;
    }
    .login {
        color: green;
        font-size: 14px;
        margin-bottom: 10px;
        text-align: center;
    }
    .success {
        color: green;
        font-size: 14px;
        margin-bottom: 10px;
        text-align: center;
    }
    .fail {
        color: red;
        font-size: 14px;
        margin-bottom: 10px;
        text-align: center;
    }
  </style>
</head>
<body>
  <%if(session.getAttribute("student")!=null) {%>
  <%Student s=(Student)session.getAttribute("student"); %>

  <header>
    <div class="nav-left">
      <h3>Welcome <%= s.getName() %></h3>
    </div>
    <div class="nav-right">
      <a href="#">View User</a>
      <a href="update.jsp">Update Data</a>
      <a href="forgot.jsp">Reset Password</a>
      <form action="logout" method="post" style="display: inline;">
      <button type="submit" class="back-btn">Logout</button>
      </form>
    </div>
  </header>
  <main>
  <% if(request.getAttribute("login")!=null) { %>
        <h3 class="login"><%=request.getAttribute("login") %></h3>
    <% } %>
    <% if(request.getAttribute("success")!=null) { %>
        <h3 class="success"><%=request.getAttribute("success") %></h3>
    <% } %>
    <% if(request.getAttribute("error")!=null){ %>
    <h3 class="fail"><%=request.getAttribute("error") %></h3>
    <% } %>
    <h1>Dashboard</h1>

    <section class="view-data">
      <h2>View Your Data</h2>
      <table>
        <tr>
          <th>Id</th>
          <th>Name</th>
          <th>Phone</th>
          <th>Mail ID</th>
          <th>Branch</th>
          <th>Location</th>
        </tr>
        <tr>
          <td><%=s.getId() %></td>
          <td><%=s.getName() %></td>
          <td><%=s.getPhone() %></td>
          <td><%=s.getMail() %></td>
          <td><%=s.getBranch() %></td>
          <td><%=s.getLoc() %></td>
        </tr>
      </table>
    </section>

    <section class="search-bar">
      <h2>Search User</h2>
      <input type="text" placeholder="Enter Student Name">
      <button>Search</button>
    </section>

    <section class="view-data">
      <table>
        <tr>
          <th>Name</th>
          <th>Phone</th>
          <th>Mail ID</th>
          <th>Branch</th>
          <th>Location</th>
        </tr>
        <tr>
          
        </tr>
      </table>
    </section>
  </main>
  <%} else {
  request.setAttribute("err", "Session expired!");  
  RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
  rd.forward(request, response);
  } %>
</body>
</html>
