<%@page import="p2.StudentDTO"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
</head>
	<body  style='justify-items:center;align-items:center'>
		
		<h1>Student Details: </h1>
	
	<form method='post' action='StudentController'>
		<div>
			<input type='submit' value='display' />
		</div>
	</form>
	
	
	<c:if test="${not empty list}">
	
		<table border="1" >
        <tr>
            <th>Student Id</th>
            <th>First Name</th>
            <th>Second Name</th>
            <th>DOB</th>
        </tr>
        <c:forEach var='l2' items='${list}'>
        	<tr>
	            <td>${l2.getStudentid()} </td>
	            <td>${l2.getFirstName()}</td>
	            <td> ${l2.getSecondName()}</td>
	            <td> ${l2.getDob()}</td>
	            
        </tr>
        </c:forEach>
        </table>
	</c:if>
	</body>
</html>
