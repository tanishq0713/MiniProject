package com.example.ShoppingCart.Controller.com;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.ShoppingCart.entity.com.User;
import com.example.ShoppingCart.repository.com.UserRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {
	
	@Autowired
	UserRepository repo;
	
	@GetMapping("/register")
	public String registerpage() {
		return "register";
	}
	
	@PostMapping("/registerUser")
	public String registerUser(User user) {
		repo.save(user);
		return "redirect:/login";
		
	}
	@GetMapping("/login")
	public String loginPage() {
		return "login";
	}
	
	@PostMapping("/loginUser")
	public String loginUser(User user,HttpSession session,Model model) {
		User dbUser = repo.findByusername(user.getUsername());
		
		if(dbUser != null && dbUser.getPassword().equals(user.getPassword()))
		{
			session.setAttribute("user",dbUser);
			
			return "redirect:/product";
			
		}
		
		model.addAttribute("error","Invalid Username or Password" );
		return "login";
	}
}
