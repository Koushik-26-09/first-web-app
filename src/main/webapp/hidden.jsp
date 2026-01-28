<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
	<meta charset="UTF-8">
	<title>Sample Link </title>
</head>
<body>
	<div class='container text-center bg-dark'>
		<div class='row'>
			<div class='col-12'>
				<form action='Hservlet' method='post' class='col-1'>
					<input type='hidden' name='h1' value='1' />
					<input type='submit' value='Google' class='btn btn-primary' />
				</form>
				<form action='Hservlet' method='post' class='col-2' >
					<input type='hidden' name='h1' value='2' />
					<input type='submit' value='Amazon' class='btn btn-secondary' />
				</form>
				<form action='Hservlet' method='post' class='col-3'>
					<input type='hidden' name='h1' value='3' />
					<input type='submit' value='Microsoft' class='btn btn-dark' />
				</form>
				<form action='Hservlet' method='post' class='col-4'>
					<input type='hidden' name='h1' value='4' />
					<input type='submit' value='Wikipedia' class='btn btn-info' />
				</form>
			</div>
			
		</div>
		
	</div>
	
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
</body>
</html>