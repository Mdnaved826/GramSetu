<%-- 
    Document   : update_complain
    Created on : Apr 8, 2025, 11:16:25 AM
    Author     : nikhi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.UserComplainCount"%>
<%@page import="dto.DTO"%>
<%@page import="dao.UserDAO"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin Dashboard - Rural Development</title>
  <style>

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      background-color: #f1f8e9;
    }

    /* Navbar */
    nav {
      background-color: #2e7d32;
      color: #ffffff;
      padding: 15px 30px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    nav h1 {
      margin: 0;
      font-size: 22px;
    }

    nav ul {
      list-style: none;
      display: flex;
      gap: 40px;
      margin: 0;
      padding: 0;
    }

    nav ul li {
      cursor: pointer;
      transition: color 0.3s;
    }
    
    nav ul a{
       text-decoration: none;
       color: #ffffff;
    }

    nav ul li:hover {
      color: #a5d6a7;
    }

    .title{
      text-align: center;
      padding: 25px;
    }

    /* Tabs */
    .tabs {
      display: flex;
      justify-content: center;
      background-color: #e0e0e0;
      margin-top: 0px;
    }

    .tab {
      padding: 15px 30px;
      cursor: pointer;
      border-bottom: 3px solid transparent;
      transition: all 0.3s ease;
    }

    .tab:hover {
      background-color: #dcedc8;
    }

    .tab.active {
      border-bottom: 3px solid #2e7d32;
      background-color: #a5d6a7;
      font-weight: bold;
    }

    .tab-content {
      display: none;
      padding: 30px;
      animation: fadeIn 0.5s ease-in-out;
    }

    .tab-content.active {
      display: block;
    }

    @keyframes fadeIn {
      from {opacity: 0;}
      to {opacity: 1;}
    }

    .card {
      background: #ffffff;
      padding: 20px;
      margin-bottom: 20px;
      margin-right: 600px;
      border-radius: 10px;
      box-shadow: 0 3px 8px rgba(0,0,0,0.1);
      transition: transform 0.2s;
    }

    .card:hover {
      transform: translateY(-3px);
    }

    .card strong {
      color: #2e7d32;
    }

    button {
      background-color: #2e7d32;
      color: white;
      border: none;
      padding: 10px 20px;
      margin-top: 10px;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s;
    }

    button:hover {
      background-color: #1b5e20;
    }

    button:disabled {
      background-color: #9e9e9e;
      cursor: not-allowed;
    }

    /* Footer */
    footer {
      background-color: #2e7d32;
      color: white;
      padding: 15px 30px;
      text-align: center;
      position: relative;
      bottom: 0;
      width: auto;
    }

    @media (max-width: 768px) {
      nav ul {
        flex-direction: column;
        gap: 10px;
      }
    }
  </style>
</head>
<body>
   <%
    String phone = (String)session.getAttribute("phone");
    String name = (String)session.getAttribute("name");
    
    if(phone==null || phone.trim().equals(""))
    {
        response.sendRedirect("login.html");
    }
    %>
  <!-- Navbar -->
  <nav>
      <h1>Welcome Admin <%=name%></h1>
    <ul>
        <a href="admin_dash.jsp"> <li>Home</li></a>
      <li onclick="showTab('waste')">History</li>
      <a href="logout.jsp"><li>Logout</li></a>
    </ul>
  </nav>

  <div class="title">
    <h1>Resolve rural problem and develop village</h1>
  </div>
  
  
  
    <h2 style="margin-left: 20px">Update database by using user gmail</h2>
    
    <div style="margin-left: 20px" class="container" id="loginContainer">
        <form id="loginForm" action="UpdateComplain" method="post">
            <input type="text" id="signup-phone" name="email" placeholder="Enter user email Number" required><br>
            <button type="submit">Update</button>
        </form>
</body>
</html>
