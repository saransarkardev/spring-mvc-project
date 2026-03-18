package com.example.springmvcproject.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.springmvcproject.dao.EmployeeRepository;
import com.example.springmvcproject.entity.Employee;

@Service
public class EmployeeService {
    @Autowired
    EmployeeRepository employeeRepository;

    public List<Employee> getAllEmployees(){
        return employeeRepository.findAll();
    }

    public Employee registerEmployee(Employee emp) {
        return employeeRepository.save(emp);
    }
}

