
package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.UpdateComplainAuthenticator;

/**
 *
 * @author nikhil
 */
public class UpdateComplain extends HttpServlet
{
   
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
       resp.sendRedirect("admin_dash.jsp");
    }
    
    protected void Post(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
       String email = req.getParameter("email");
       UpdateComplainAuthenticator ua = new UpdateComplainAuthenticator();
       boolean update = ua.isUpdate(email);
       
       if(update){
           System.out.println("Update successfully");
       }
       else{
           System.out.println("Database didn't updated");
       }
       
    }
    
    

    
}
