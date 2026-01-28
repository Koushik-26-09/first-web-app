<%@page import="p2.AddDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add two numbers</title>
</head>
	<body style='justify-items:center;align-items:center'>
		<%
			AddDTO ob=new AddDTO();
			String msg="";
			if (request.getAttribute("ans")!=null){
				ob=(AddDTO) request.getAttribute("ans");
			}
			if(request.getAttribute("Error")!=null){
				msg=(String) request.getAttribute("Error");
			}
		%>
		<h1>Addition of two numbers</h1>
		<%= msg %>
		
		<form action='Addcontroller' method='post'>
			<div>
				Enter Number 1: <input type='text' name='num1' value='<%= ob.getNum1() %>'  />
			</div>
			<div>
				Enter Number 2: <input type='text' name='num2' value='<%= ob.getNum2() %>'  />
			</div>
			
			<div>
				Result :<input type='text' name='result' value='<%= ob.getResult() %>'  disabled />
			</div>
			
			<div>
				<input type='submit' name='submit' value='Add'/>
			</div>
		</form>
	</body>
</html>