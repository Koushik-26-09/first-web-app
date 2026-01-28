<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet"
      integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
      crossorigin="anonymous">
</head>
<body class="bg-light">
 
<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card shadow-lg" style="width: 30rem;">
        <div class="card-header bg-dark text-white text-center">
            <h3>Edit Student</h3>
        </div>
        <div class="card-body">
            <form action="	" method="post">
                <div class="mb-3">
                    <label for="id" class="form-label">Student ID</label>
                    <input class="form-control" type="text" name="studentid" id="id"
                           value='<%= request.getParameter("a1")%>' readonly/>
                </div>
                <div class="mb-3">
                    <label for="id1" class="form-label">First Name</label>
                    <input class="form-control" type="text" name="fname" id="id1"
                           value='<%= request.getParameter("a2")%>'/>
                </div>
                <div class="mb-3">
                    <label for="id2" class="form-label">Last Name</label>
                    <input class="form-control" type="text" name="lname" id="id2"
                           value='<%= request.getParameter("a3")%>'/>
                </div>
                <div class="mb-3">
                    <label for="id3" class="form-label">Date of Birth</label>
                    <input class="form-control" type="text" name="dob" id="id3"
                           value='<%= request.getParameter("a4")%>'/>
                </div>
                <input type="hidden" name="e" value="1"/>
                <div class="d-grid">
                    <button type="submit" class="btn btn-success">Update Student</button>
                </div>
            </form>
        </div>
        <div class="card-footer text-muted text-center">
            &copy; 2026 Student Management System
        </div>
    </div>
</div>
 
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>
</html>
 