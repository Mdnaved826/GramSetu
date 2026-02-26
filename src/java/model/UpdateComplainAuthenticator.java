
package model;

import db.DbConnector;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author nikhi
 */
public class UpdateComplainAuthenticator
{
     public boolean isUpdate(String email)
   {
        try
        {
            Statement st = DbConnector.getStatement();
            String query = "UPDATE complains SET status = 'completed' where email='"+email+"'";
            System.out.println("Update Faculty Query = "+query);
            int i = st.executeUpdate(query);
            if(i>0)
            {
                return true;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return false;
    }
}
