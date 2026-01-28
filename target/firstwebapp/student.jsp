<%@page import="p2.StudentDTO"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
</head>
	<body  style='justify-items:center;align-items:center'>
		<%
		 List<StudentDTO> list=null;
		String msg="";
		if(request.getAttribute("list")!=null){
			list=( List<StudentDTO> ) request.getAttribute("list");
			
		}
		if(request.getAttribute("error")!=null){
			msg=(String) request.getAttribute("error");
		}
		
	
		%>
		<h1>Student Details: </h1>
	<% if (msg != null && !msg.isEmpty()) { %>
    <p style="color:red;"><%= msg %></p>
	<% } %>
	<form method='post' action='StudentController'>
		<div>
			<input type='submit' value='display' />
		</div>
	</form>
<% if (list != null && !list.isEmpty()) { %>
    <table border="1" >
        <tr>
            <th>Student Id</th>
            <th>First Name</th>
            <th>Second Name</th>
            <th>DOB</th>
        </tr>
        <% 
            
            for (Object obj : list) { 
                StudentDTO student = (StudentDTO) obj;
        %>
        <tr>
            <td><%= student.getStudentid() %></td>
            <td><%= student.getFirstName() %></td>
            <td><%= student.getSecondName() %></td>
            <td><%= student.getDob() %></td>
        </tr>
        <% } %>
    </table>
<% } else { %>
    <p>No student records found.</p>
<% } %>
	</body>
</html>
