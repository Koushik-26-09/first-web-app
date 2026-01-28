<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored = "false"  %>
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<meta charset="UTF-8">
<title>Home</title>
</head>
<body>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
 
<% String uname = (String)session.getAttribute("uname");%>
 
	<nav class="navbar bg-dark text-light p-1 d-flex flex-row justify-content-between">
	       <div>
	       		home page
	       </div>
	       <div class='d-flex flex-row'>
	       	<a href="addstudent.jsp" class="link-light me-3">Insert Student</a>
		       	
	
	
	       </div>
	</nav>
<div class="container mt-5 text-center">
	<c:if test="${ not empty list1}">
	<table border="1" style = "padding:2px;" class="table table-light table-hover">
	<tr class="table-dark"><th>Student Id</th><th>First Name</th><th>Last Name</th><th>DOB</th><th>Edit</th><th>Delete</th></tr>
	<c:forEach var ="l2" items ="${list1}" >
	 <tr>
                <td>${l2.getStudentid()}</td>
                <td>${l2.getFirstname()}</td>
                <td>${l2.getLastname()}</td>
                <td>${l2.getDob()}</td>
                <td><a href="edit.jsp?a1=${l2.getStudentid()}&a2=${l2.getFirstname()}&a3=${l2.getLastname()}&a4=${l2.getDob()}" class ="btn btn-dark text-light">Edit</a></td>
               <td>
			    <form action=Studentinsertcontroller method="post" style="display:inline;">
			        <input type="hidden" name="d" value="2"/>
			        <input type="hidden" name="studentid" value="${l2.getStudentid()}"/>
			        <button type="submit" class="btn btn-danger text-light">Delete</button>
			    </form>
			  </td>
 
            </tr>
	</c:forEach>
	</table>
</c:if>
<c:if test="${empty list1}"> 
	<div class="alert alert-warning text-center"> No records found </div> 
</c:if>

</div>
 
<footer class="bg-dark text-white text-center py-1 mt-auto fixed-bottom">
<p class="container">Welcome</p>
</footer>
</body>
</html>