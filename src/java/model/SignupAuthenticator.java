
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
public class SignupAuthenticator
{
    public boolean isRegistration(DTO user)
    {
        try
        {
           Connection con = DbConnector.getConnection();
           PreparedStatement pst = con.prepareStatement("INSERT INTO user VALUES (?,?,?,?,?)");
           
           pst.setString(1, user.getName());
           pst.setString(2, user.getPhone());
           pst.setString(3, user.getPassword());
           pst.setString(4, user.getEmail());
           pst.setString(5, user.getAddress());
           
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
