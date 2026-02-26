
package dao;

/**
 *
 * @author nikhil
 */
import db.DbConnector;
import dto.DTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author nikhil
 */
public class UserDAO 
{
  public DTO userData(int id)
  {
       
   DTO user=new DTO(); 
   try
   {
      Statement st=DbConnector.getStatement();
     
      String query="SELECT * FROM complains WHERE id ="+id+"";
       System.out.println("query="+query);
       
       ResultSet rs=st.executeQuery(query);
       if(rs.next())
       {
           user.setName(rs.getString(2));
           user.setEmail(rs.getString(3));
           user.setType(rs.getString(4));
           user.setDescription(rs.getString(5));
           user.setTime(rs.getString(6));
           return user;
       }
   }
       catch(SQLException e)
       {
         System.out.println(e);      
       }
   return null;
  }
}