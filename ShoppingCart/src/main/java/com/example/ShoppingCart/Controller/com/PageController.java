package com.example.ShoppingCart.Controller.com;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.ShoppingCart.entity.com.Product;
import com.example.ShoppingCart.repository.com.ProductRepository;
@Controller
public class PageController {

    @Autowired
    ProductRepository repo;

    @GetMapping("/productpage")
    public String productPage() {
        return "product";
    }

    @PostMapping("/saveProduct")
    public String save(Product p) {
        repo.save(p);
        return "redirect:/cart";
    }

    @GetMapping("/cart")
    public String cart(Model model) {

        List<Product> list = repo.findAll();
        model.addAttribute("products", list);

        return "cart";
    }
    
  
}