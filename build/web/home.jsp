<%-- 
    Document   : home
    Created on : Apr 7, 2025, 3:26:06 PM
    Author     : nikhil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Gram Setu</title>
  <link rel="stylesheet" href="style.css" />
  
  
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
  <nav>
    <h1 class="gramsetu">Gram Vikas</h1>
    <ul>
      <li><a href="#home">Home</a></li>
      <li><a href="#complaints">Complaints</a></li>
      <li><a href="#info">Information</a></li>
      <li><a href="#contact">Contact</a></li>
      <li><a href="logout.jsp"><button>Logout </button></a></li>
    </ul>
  </nav>

  <section id="home" class="section">
    <h2>Welcome <%=name %> in Gram Vikas</h2>
    <p>Connecting rural communities with solutions</p>
  </section>

  <section id="complaints" class="section">
    <h2>Submit a Complaint</h2>
    <form id="complaintForm" action="ComplainChecker" method="post">
        <input type="text" id="name" name="name" placeholder="Your Name" required=""/>
        <input type="email" id="email" name="email" placeholder="Your Email" required=""/>
      <select id="category" name="type">
        <option value="roads">Roads</option>
        <option value="electricity">Electricity</option>
        <option value="water">Water</option>
        <option value="other">Other</option>
      </select>
      <textarea id="complaintText" name="description" placeholder="Describe your complaint..." rows="6" required=""></textarea>
      <button type="submit">Submit Complaint</button>
      
       <span id="msg"></span>
    </form>

  </section>

  <section id="info" class="section">
    <h2>Information Section</h2>
    
    <button id="gs" type="submit"><a href="govnScheme.jsp">Govenment Schemes</a></button>
    
    
  </section>

  <section id="contact" class="section">
    <h2>Contact Us</h2>
    <p>Email: support@gramsetu.org</p>
    <p>Phone: +91-9876543210</p>
  </section>
    <script>
        var msg = document.getElementById(msg)
        complaintForm.addEventListener('submit', function (e) {
        e.preventDefault();
        complaintForm.reset();
//        msg.innerHTML = "Sended"
        });

//const infoCards = document.getElementById('infoCards');
//const searchSchemes = document.getElementById('searchSchemes');
//let schemes = [
//  { title: "Compost Subsidy Yojana", desc: "Provides subsidies to farmers who convert agri waste into compost." },
//  { title: "Agri Waste to Biogas", desc: "Support scheme for installing biogas plants in rural areas." },
//  { title: "Crop Residue Management", desc: "Encourages use of crop residue management machinery." },
//  { title: "Bio-Enzyme Training", desc: "Workshops for women SHGs to convert agri waste into cleaning products." }
//];
//
//searchSchemes.addEventListener('input', renderSchemes);
//
//function renderSchemes() {
//  infoCards.innerHTML = '';
//  const search = searchSchemes.value.toLowerCase();
//  const filtered = schemes.filter(s => s.title.toLowerCase().includes(search));
//
//  filtered.forEach(s => {
//    const card = document.createElement('div');
//    card.className = 'card';
//    card.innerHTML = `<h4>${s.title}</h4><p>${s.desc}</p>`;
//    infoCards.appendChild(card);
//  });
//}
//
//renderSchemes();

    // Prevent back button
    history.pushState(null, null, location.href);
    window.onpopstate = function () {
        history.go(1);
    };
    </script>
</body>
</html>