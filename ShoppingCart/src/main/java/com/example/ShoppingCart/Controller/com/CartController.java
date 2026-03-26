package com.example.ShoppingCart.Controller.com;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.ShoppingCart.entity.com.Cartitems;
import com.example.ShoppingCart.entity.com.Product;
import com.example.ShoppingCart.repository.com.CartRepository;
import com.example.ShoppingCart.repository.com.ProductRepository;

import jakarta.servlet.http.HttpSession;


@RestController
@RequestMapping("/cartpage")

public class CartController {

	@Autowired
	private ProductRepository repo;
	
	@Autowired
	private CartRepository cartrepo;
	
	@PostMapping("/{productId}")
	public Cartitems addtoCart(@PathVariable Long productId) {
		
		Product product = repo.findById(productId).orElse(null);
		
		Cartitems item = new Cartitems();
		item.setProduct(product);
		item.setQuantity(1);
		
		return cartrepo.save(item);
	}
	
	@GetMapping
	public List<Cartitems> getCart(){
		return cartrepo.findAll();
	}
	
	@DeleteMapping("/{id}")
	public String remove (@PathVariable Long id) {
		
		cartrepo.deleteById(id);
		return "Deleted";
	}
	  @GetMapping("/cart")
	    public String cartPage(HttpSession session) {
	    	if(session.getAttribute("user")==null) {
	    		return "redirect:/login";
	    	}
	    	return "cart";
	    }
	
}
