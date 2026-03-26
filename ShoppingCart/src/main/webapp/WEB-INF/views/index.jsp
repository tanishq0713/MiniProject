<!--<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>

	<div class="container mt-5">
		<h2 class="mb-4 text-center">
			Shopping Cart
		</h2>
		<div class="card p-3 mb-4">
			<h3>
				Add Product
			</h3>
			Enter Product Name:<input type="text" id="name" class="form-control mb-2" placeholder="Product name"/>
			Enter Price : <input type="number" id="price" class="form-control mb-2" placeholder="Price" />
			
			<button class="btn btn-success" onclick="addProduct()"  >Add Product</button>
			
		</div>
		<div class="card p-3 mb-4">
			<h4>Products</h4>
			
			<button class="btn btn-primary mb-2" onclick="loadProduct()">Load Products</button>
			<ul id="productList" class="list-group"></ul>
				</div>
				
				<div class="card p-3">
					<h4>Cart</h4>
                      <button class="btn btn-warning mb-2" onclick="loadCart()">View Cart</button>
					  
					  <ul id="cartList" class="list-group"></ul>					
				</div>
	</div>
	
	<script>

	function addProduct(){
	    const product = {
	        name: document.getElementById("name").value,
	        price: document.getElementById("price").value
	    };

	    fetch('/product',{
	        method:'POST',
	        headers:{'Content-Type':'application/json'},
	        body: JSON.stringify(product)
	    })
	    .then(res => res.json())
	    .then(()=>{
	        alert("Product added");
	        loadProduct();
	    });
	}

	function loadProduct(){
	    fetch('/product')
	    .then(res => res.json())
	    .then(data=>{
	        let list = document.getElementById("productList");
	        list.innerHTML="";

	        data.forEach(p=>{
	            let li=document.createElement("li");
	            li.className="list-group-item d-flex justify-content-between";

	            li.innerHTML=`
	                ${p.name} - ₹${p.price}
	                <button class="btn btn-sm btn-success" onclick="addToCart(${p.id})">Add</button>
	            `;
	            list.appendChild(li);
	        });
	    });
	}

	function addToCart(id){
	    fetch('/cart/' + id, { method:'POST' })
	    .then(()=> alert("Added to cart"));
	}

	function loadCart(){
	    fetch("/cart")
	    .then(res => res.json())
	    .then(data=>{
	        let list= document.getElementById("cartList");
	        list.innerHTML="";

	        data.forEach(c=>{
	            let li=document.createElement("li");
	            li.className="list-group-item";

	            li.innerHTML=`
	                ${c.product.name} - Qty: ${c.quantity}
	                <button class="btn btn-danger btn-sm float-end" onclick="removeItem(${c.id})">Delete</button>
	            `;
	            list.appendChild(li);
	        });
	    });
	}

	function removeItem(id){
	    fetch('/cart/' + id, { method:'DELETE' })
	    .then(()=>{
	        alert("Removed");
	        loadCart();
	    });
	}

	</script>


</body>
</html>--!>