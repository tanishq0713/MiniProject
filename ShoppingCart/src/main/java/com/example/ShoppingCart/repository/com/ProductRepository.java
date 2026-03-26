package com.example.ShoppingCart.repository.com;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.ShoppingCart.entity.com.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {

}
