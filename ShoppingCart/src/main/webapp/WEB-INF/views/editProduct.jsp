<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>Cart</title>
</head>

<body>

<form action="/product/updateProduct" method="post">

    <input type="hidden" name="id" value="${product.id}">
    
    Name: <input type="text" name="name" value="${product.name}"><br><br>
    
    Price: <input type="number" name="price" value="${product.price}"><br><br>

    Quantity: <input type="number" name="quantity" value="${product.quantity}"><br><br>

    <button type="submit">Update Product</button>
    
</form>
</div>

</body>
</html>