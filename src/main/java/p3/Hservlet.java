package p3;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Hservlet
 */
//@WebServlet("/Hservlet")
public class Hservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Hservlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Map<String,String> m1=new HashMap<>();
			m1.put("1", "https://www.google.com/");
			m1.put("2", "https://www.amazon.in/");
			m1.put("3", "https://www.microsoft.com/en-in");
			m1.put("4", "https://www.wikipedia.org/");
			
			response.sendRedirect(m1.get(request.getParameter("h1")));
		} catch (Exception e) {
			
		}
	}

}
