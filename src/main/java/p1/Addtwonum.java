package p1;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


//@WebServlet("/Addtwonum")
public class Addtwonum extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Addtwonum() {
        
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		try  {
			out.print("<html><body><h1>Calculating  of two numbers</h1><form action='Addtwonum' method='post'>"
					+ "<br />Enter num1:<input type='text' name='num1' value='0' />"
					+ "<br />Enter num2:<input type='text' name='num2' value='0' />"
					+ "<br /><input type='radio' name='operator' value='add'  />Add"
					+ "<br /><input type='radio' name='operator' value='sub'/>Sub"
					+ "<br /><input type='radio' name='operator' value='mul' />Mul"
					+ "<br /><input type='radio' name='operator' value='div' />Div"
					+ "<br />Result<input disabled type='text' name='result' value='0' />"
					+ "<br><input type='submit' value='submit' />"
					+ "</form></body></html>");
			
		
		}catch (Exception e) {
			
		}
	}

	class Addition {
		
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		PrintWriter out = response.getWriter();
		try  {
			int n1=Integer.parseInt(request.getParameter("num1"));
			int n2=Integer.parseInt(request.getParameter("num2"));
			int ans=0;
			String ms="";
			String operator=request.getParameter("operator");
			if(operator.equals("add")) {
				ans=n1+n2;
				ms="Add";
			}else if(operator.equals("sub")) {
				ans=n1-n2;
				ms="Sub";
			}else if(operator.equals("mul")) {
				ans=n1*n2;
				ms="Mul";
			}else if(operator.equals("div")) {
				ans=n1/n2;
				ms="Div";
			}
			
			out.print("<html><body><h1>Calculating  of two numbers</h1><form action='Addtwonum' method='post'>"
					+ "<br />Enter num1:<input type='text' name='num1' value='0' />"
					+ "<br />Enter num2:<input type='text' name='num2' value='0' />"
					+ "<br /><input type='radio' name='operator' value='add'  />Add"
					+ "<br /><input type='radio' name='operator' value='sub'/>Sub"
					+ "<br /><input type='radio' name='operator' value='mul' />Mul"
					+ "<br /><input type='radio' name='operator' value='div' />Div"
					+ "<br />"
					+ "<br />"
					+ ms+":"
					+ "<input disabled type='text' name='result' value='"
					+ ans
					+ "' />"
					+ ""
					+ "<br /><input type='submit' value='submit' />"
					+ "</form></body></html>");
			
			
		}catch (Exception e) {
		
			out.print("<html><body><form>"
					+ e.getMessage()
					+ "<br><input type='submit' value='back' />"
					+ "</form></body></html>");
			
			
		}
	}

}
