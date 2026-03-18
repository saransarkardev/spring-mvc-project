package com.example.service;

import com.example.model.Product;
import com.example.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Service
public class ProductService {

    @Autowired
    ProductRepository productRepository;

//    List<Product> products = new ArrayList<>(Arrays.asList(
//            new Product(101, "Iphone 14 Plus", 60000),
//            new Product(102, "Samsung S25 Ultra", 90000),
//            new Product(103, "Airpods 3 pro", 30000)));

    public List<Product> getProducts() {
        return productRepository.findAll();
    }

    public Product getProductById(int prodId) {
        return productRepository.findById(prodId).orElse(new Product());
    }

    public void addProduct(Product product) {
        productRepository.save(product);
    }

    public void updateProduct(Product product) {
       productRepository.save(product);
    }

    public void deleteProductById(int prodId) {
        productRepository.deleteById(prodId);
    }
}
