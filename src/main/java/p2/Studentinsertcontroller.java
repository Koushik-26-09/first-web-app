package p2;
 
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
//@WebServlet("/Studentinsertcontroller")
public class Studentinsertcontroller extends HttpServlet {
    private static final long serialVersionUID = 1L;
 
    public Studentinsertcontroller() {
        super();
    }
 
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
 
        try {
            StudentDAO dao = new StudentDAO();

            if ("1".equals(request.getParameter("e"))) {
                StudentDTO od = new StudentDTO();
                od.setStudentid(Integer.parseInt(request.getParameter("studentid")));
                od.setFirstname(request.getParameter("fname"));
                od.setLastname(request.getParameter("lname"));
                od.setDob(request.getParameter("dob"));
 
                dao.updateStudents(od);
                request.setAttribute("list1", dao.getAllStudents());
                RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
                rd.forward(request, response);
 
            }
           
            else if ("2".equals(request.getParameter("d"))) {
                int studentid = Integer.parseInt(request.getParameter("studentid"));
                dao.deleteStudent(studentid);
                request.setAttribute("list1", dao.getAllStudents());
                RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
                rd.forward(request, response);
 
            }
         
            else {
                StudentDTO od = new StudentDTO();
                od.setStudentid(Integer.parseInt(request.getParameter("studentid")));
                od.setFirstname(request.getParameter("fname"));
                od.setLastname(request.getParameter("lname"));
                od.setDob(request.getParameter("dob"));
 
                dao.insertStudents(od);
                request.setAttribute("msg", "Record added");
                RequestDispatcher rd = request.getRequestDispatcher("addstudent.jsp");
                rd.forward(request, response);
            }
 
        } catch (Exception ex) {
            request.setAttribute("msg", ex.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("addstudent.jsp");
            rd.forward(request, response);
        }
    }
}
 