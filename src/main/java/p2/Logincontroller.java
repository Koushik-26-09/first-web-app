package p2;
 
import java.io.IOException;
 
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
 
 
/**
* Servlet implementation class Logincontroller
*/
//@WebServlet("/Logincontroller")
public class Logincontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Logincontroller() {
        super();
        // TODO Auto-generated constructor stub
    }
 
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}
 
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher rd;
		try {
			LoginDTO od = new LoginDTO();
			od.setUname(request.getParameter("uname"));
			od.setPswd(request.getParameter("pswd"));
			LoginDAO dao = new LoginDAO();
			if(!dao.checkLogin(od))
			{
				throw new Exception("Invalid login details");
			}
			rd = request.getRequestDispatcher("home.jsp");
			HttpSession hs = request.getSession();
			request.setAttribute("list1", new StudentDAO().getAllStudents());
			hs.setAttribute("uname", od.getUname());
			rd.forward(request, response);
		} catch (Exception e) {
			rd = request.getRequestDispatcher("login.jsp");
			request.setAttribute("msg", e.getMessage());
			rd.forward(request, response);
		}
	}
 
}
 