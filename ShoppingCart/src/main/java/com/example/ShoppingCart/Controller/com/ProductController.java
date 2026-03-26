package com.example.ShoppingCart.Controller.com;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.ShoppingCart.entity.com.Product;
import com.example.ShoppingCart.repository.com.ProductRepository;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/product")
public class ProductController {

    @Autowired
    private ProductRepository repo;

    @GetMapping
    public String getAll(Model model){
        model.addAttribute("products", repo.findAll());
        return "product";
    }

    @PostMapping
    public String addProduct(Product p) {
        repo.save(p);
        return "redirect:/cart";
    }

    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable long id){
        repo.deleteById(id);
        return "redirect:/cart";
    }

    @GetMapping("/edit/{id}")
    public String editProduct(@PathVariable long id, Model model) {
        Product p = repo.findById(id).orElse(null);
      
        model.addAttribute("product", p);
        return "editProduct";
    }

    @PostMapping("/updateProduct")
    public String updateProduct(Product p) {
        repo.save(p);
        return "redirect:/cart";
    }
    
    @GetMapping("/product")
    public String productPage(HttpSession session) {
    	if(session.getAttribute("user")==null) {
    		return "redirect:/login";
    	}
    	return "product";
    }
    
}