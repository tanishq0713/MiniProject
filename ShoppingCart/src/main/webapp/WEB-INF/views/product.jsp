<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
			
	<title>Product Page</title>
	
	<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>	
<body>
	
	<div class="container mt-4">
		<h2>Add Product</h2>
		<form action="/saveProduct" method="post"">
		
			<div class="mb-3">
				
				<label>ProductName</label>
				<input type="text" name="name" class="form-control"/>
				
			</div>
			
			<div class="mb-3">
				<label>Price</label>
				<input type="number" name="price" class="form-control"/>
				
			</div>
			
			<div class="mb-3">
				<label>Quantity</label>
				<input type="number" name="quantity" class="form-control"/>
				
			</div>
			
			<button class="btn btn-primary">ADD Product</button>			
		</form>
		<hr>
		<a href="/cart" class="btn btn-success">ViewCart</a>
	</div>
</body>
</html>