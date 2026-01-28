package p2;
 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
 
public class StudentDAO {
	public List<StudentDTO> getAllStudents()throws Exception
	{
		Connection co = DBConnect.getConnection();
		PreparedStatement ps = co.prepareStatement("Select * from studentdetails");
		ResultSet rs = ps.executeQuery();
		List<StudentDTO> l1 = new ArrayList<>();
		while(rs.next())
		{
			StudentDTO ob = new StudentDTO();
			ob.setStudentid(rs.getInt(1));
			ob.setFirstname(rs.getString(2));
			ob.setLastname(rs.getString(3));
			ob.setDob(rs.getString(4));
			l1.add(ob);
		}
		return l1;
	}
	public void  insertStudents(StudentDTO ob)throws Exception
	{
		Connection co = DBConnect.getConnection();
		PreparedStatement ps = co.prepareStatement("insert into studentdetails values(?,?,?,?)");
		ps.setInt(1,ob.getStudentid());
		ps.setString(2,ob.getFirstname());
		ps.setString(3,ob.getLastname());
		ps.setString(4,ob.getDob());
		ps.executeUpdate();
	}
	public void updateStudents(StudentDTO od)throws Exception
	{
		Connection con = DBConnect.getConnection();
		PreparedStatement ps = con.prepareStatement( "UPDATE studentdetails SET firstname=?, lastname=?, dob=? WHERE studentid=?");
		ps.setString(1, od.getFirstname());
		ps.setString(2, od.getLastname());
		ps.setString(3, od.getDob());
		ps.setInt(4, od.getStudentid());
		ps.executeUpdate();
	}
	public void deleteStudent(int studentid) throws Exception
	{
		Connection con = DBConnect.getConnection();
		PreparedStatement ps = con.prepareStatement( "DELETE from studentdetails  WHERE studentid=?");
		ps.setInt(1, studentid);
		ps.execute();
	}
 
}
 