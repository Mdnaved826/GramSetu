
package model;

import db.DbConnector;
import dto.DTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 *
 * @author nikhi
 */
public class ComplainAuthenticator 
{
  public boolean isComplain(DTO complain)
    {
        try
        {
           Connection con = DbConnector.getConnection();
           PreparedStatement pst = con.prepareStatement("INSERT INTO complains(name,email,type,description) VALUES (?,?,?,?)");
           
           pst.setString(1, complain.getName());
           pst.setString(2, complain.getEmail());
           pst.setString(3, complain.getType());
           pst.setString(4, complain.getDescription());
           
           int i = pst.executeUpdate();
           if(i>0)
           {
               return true;
           } 
        }
        catch (SQLException ex) 
        {
            System.out.println(ex);   
        }
        return false;
    }
      
}
