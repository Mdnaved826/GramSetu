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
<!--        <a href="update_complain.jsp"> -->
            <li>Update Complains</li></a>
      <li onclick="showTab('waste')">History</li>
      <a href="logout.jsp"><li>Logout</li></a>
    </ul>
  </nav>

  <div class="title">
    <h1>Resolve rural problem and develop village</h1>
  </div>
  
  
  
    <h2 style="margin-left: 20px">User Complaints</h2>
    
    <%
        UserComplainCount total_data = new UserComplainCount();
        int total = total_data.count();
        
        for (int i = 1; i <= total; i++) {
        UserDAO userinfo = new UserDAO();
        DTO user1  = userinfo.userData(i);
//        DTO user = new DTO();
        name = user1.getName();
        String email = user1.getEmail();
        String type = user1.getType();
        String description = user1.getDescription();
        String time = user1.getTime();
        
        %>
    <div class="card">
<!--        <form action="UpdateComplain" method="post">-->
       <strong>User :</strong> <%=name %> <br>
      <strong>Email :</strong> <%=email %><br>
      <strong>Issue :</strong> <%=type %><br>
      <strong>Description:</strong> <%=description %><br>
      <span>Time : </span><%=time %><br>
<!--      <input type="email" name="email" placeholder="Enter user email for verification before submission" required=""><br>-->
      <button>Mark as Resolved</button>
<!--      </form>-->
    </div>
    <%
        }
    %>

  
    

  <!-- Footer -->
  <footer>
    &copy; 2025 Rural Development Initiative | All rights reserved.
  </footer>

<!--   JS for Tab and Status 
-->  <script>
//    function showTab(tabId) {
//      document.querySelectorAll('.tab').forEach(tab => tab.classList.remove('active'));
//      document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
//
//      document.querySelector(`.tab[onclick="showTab('${tabId}')"]`).classList.add('active');
//      document.getElementById(tabId).classList.add('active');
//    }

    function updateStatus(button) {
      const status = button.parentElement.querySelector('.status');
      status.textContent = "Status: Resolved";
      button.disabled = true;
      button.textContent = "Updated";
    }
  </script>

</body>
</html>
