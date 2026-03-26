package com.example.ShoppingCart.repository.com;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.ShoppingCart.entity.com.Cartitems;

public interface CartRepository extends JpaRepository<Cartitems, Long> {

}
