package com.example.ShoppingCart.repository.com;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.ShoppingCart.entity.com.User;

public interface UserRepository extends JpaRepository<User, Long> {

	User findByusername(String username);
}
