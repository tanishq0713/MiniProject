<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
			
	<title>Login Page</title>
	
	<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>	
<body class="container mt-5">

	<h2>User Login</h2>
	
	<form action="/loginUser" method="post">
		<input type="text" name="username" placeholder="Username" class="form-control mb-5"/>
		<input type="password" name="password" placeholder="Password" class="form-control mb-5"/>

		<button class="btn btn-primary">Login</button>
		
	</form>
	
	<h3><a href="/register"> New User? Register</a></h3>
	
</body>
</html>