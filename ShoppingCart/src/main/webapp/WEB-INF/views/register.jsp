<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
			
	<title>Registration Page</title>
	
	<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>	
<body class="container mt-5">

	<h2>User Registration</h2>
	
	<form action="/registerUser" method="post">
		<input type="text" name="username" placeholder="Username" class="form-control mb-5"/>
		<input type="email" name="email" placeholder="Email" class="form-control mb-5"/>
		<input type="password" name="password" placeholder="Password" class="form-control mb-5"/>

		<button class="btn btn-success">Register</button>
		
	</form>
	
	<a href="/login">Already Registered? Login</a>
	
</body>
</html>