package controller;

import dto.DTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.SignupAuthenticator;


/**
 *
 * @author nikhil
 */
public class SignupChecker extends HttpServlet 
{
    
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("login.html");
    }
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
        {
      String name=req.getParameter("name");
      String phone=req.getParameter("phone");
      String password=req.getParameter("password");
      String email=req.getParameter("email");
      String address=req.getParameter("address");
           
      DTO user = new DTO();
      
      user.setName(name);
      user.setPhone(phone);
      user.setPassword(password);
      user.setEmail(email);
      user.setAddress(address);
      
        SignupAuthenticator authenticator= new SignupAuthenticator();
        boolean registration = authenticator.isRegistration(user);
        
      if(registration)
      {
         resp.sendRedirect("login.html");
      }
      else
      {
          resp.sendRedirect("signup.html");
      }
      
    }   
    }
   
}
