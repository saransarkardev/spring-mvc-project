package com.example.spring_security_p1.controllers;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DemoController {

    @GetMapping("/")
    public String hello(HttpServletRequest request) {
        return "hello, " + "Session ID: " + request.getSession().getId();
    }
}



