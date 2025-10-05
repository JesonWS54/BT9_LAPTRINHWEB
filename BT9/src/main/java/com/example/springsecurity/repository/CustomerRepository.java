package com.example.springsecurity.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.springsecurity.model.Customer;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, String> {
}