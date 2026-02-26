package controller;

import dto.DTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ComplainAuthenticator;


/**
 *
 * @author nikhil
 */
public class ComplainChecker extends HttpServlet 
{

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
            resp.sendRedirect("home.jsp");
    }
    
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String type = req.getParameter("type");
            String description = req.getParameter("description");
            
            DTO complain = new DTO();
            complain.setName(name);
            complain.setEmail(email);
            complain.setType(type);
            complain.setDescription(description);
            
            ComplainAuthenticator ca = new ComplainAuthenticator();
            boolean success = ca.isComplain(complain);
            
            if(success)
            {
                System.out.println("Your Complain registered");
            } 
            else{
                System.out.println("Complain Failed");
            }
            
    }
}
