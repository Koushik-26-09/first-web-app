<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored = "false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet"
      integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
      crossorigin="anonymous">
</head>
<body class="bg-light">
 
<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card shadow-lg" style="width: 30rem;">
        <div class="card-header bg-dark text-white text-center">
            <h3>Add New Student</h3>
        </div>
        <div class="card-body">
            <!-- Display message -->
            <c:if test="${msg!=null}">
                <div class="alert alert-info text-center">${msg}</div>
            </c:if>
 
            <form action="Studentinsertcontroller" method="post">
                <div class="mb-3">
                    <label for="id" class="form-label">Student ID</label>
                    <input type="text" class="form-control" name="studentid" id="id" required/>
                </div>
                <div class="mb-3">
                    <label for="id1" class="form-label">First Name</label>
                    <input type="text" class="form-control" name="fname" id="id1" required/>
                </div>
                <div class="mb-3">
                    <label for="id2" class="form-label">Last Name</label>
                    <input type="text" class="form-control" name="lname" id="id2" required/>
                </div>
                <div class="mb-3">
                    <label for="id3" class="form-label">Date of Birth</label>
                    <input type="text" class="form-control" name="dob" id="id3" placeholder="YYYY-MM-DD" required/>
                </div>
                <div class="d-grid mb-2">
                    <button type="submit" class="btn btn-success">Add Student</button>
                </div>
            </form>
 
            <form action="StudentController" method="post">
                <div class="d-grid">
                    <button type="submit" class="btn btn-dark">Show All Students</button>
                </div>
            </form>
        </div>
    </div>
</div>
 
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>
</html>
 