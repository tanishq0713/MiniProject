<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>Cart</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>

<body>

<div class="container mt-4">

<h2>Cart Items</h2>

<table class="table table-bordered">

<tr>
<th>ID</th>
<th>Name</th>
<th>Price</th>
<th>Quantity</th>
<th>Actions</th>
</tr>

<c:forEach var="p" items="${products}">

<tr>
<td>${p.id}</td>
<td>${p.name}</td>
<td>${p.price}</td>
<td>${p.quantity}</td>
<td>
    <a href="/product/edit/${p.id}" class="btn btn-warning">Edit</a>
    <a href="/product/delete/${p.id}" class="btn btn-danger">Delete</a>
</td>
</tr>

</c:forEach>



</table>

<a href="/productpage" class="btn btn-primary">Add More Products</a>

</div>

</body>
</html>