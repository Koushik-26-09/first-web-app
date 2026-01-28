package p2;
 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
 
public class LoginDAO {
 
	public boolean checkLogin(LoginDTO ob) throws Exception
	{
		Connection con = DBConnect.getConnection();
		PreparedStatement ps =con.prepareStatement("select * from login where uname=? and pswd=?");
		ps.setString(1, ob.getUname());
		ps.setString(2, ob.getPswd());
		ResultSet rs = ps.executeQuery();
		return rs.next();
	}
}