package p1;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/table")
public class MathematicalTable extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    
        PrintWriter out = response.getWriter();

        out.println("<html><head></head><body>");
        out.println("<h2>Enter a number:</h2>");
        out.println("<form method='post'>");
        out.println("Number: <input type='number' name='num' required>");
        out.println("<input type='submit' value='Show Table'>");
        out.println("</form>");
        out.println("</body></html>");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
        PrintWriter out = response.getWriter();

        String numStr = request.getParameter("num");

        out.println("<html><head><title>Multiplication Table</title></head><body>");
        out.println("<h2 style='color:red; padding:3px;'>Multiplication Table</h2>");
        
        try {
            int num = Integer.parseInt(numStr);

            out.println("<table>");
            for (int i = 1; i <= 10; i++) {
                out.println("<tr style='color:red;'><td>" + num +" x " + i + "=</td><td>" + (num*i) + "</td></tr>");
            }
            out.println("</table>");

        } catch (Exception e) {
            out.println("<p style='color:red;'>Invalid input. Please enter a valid number.</p>");
            out.println("<br/>");
        }
        out.println("</body></html>");
    }
}