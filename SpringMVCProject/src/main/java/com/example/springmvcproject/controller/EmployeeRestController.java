package com.example.springmvcproject.controller;

import com.example.springmvcproject.entity.Employee;
import com.example.springmvcproject.services.EmployeeService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/")
public class EmployeeRestController {

    @Autowired
    EmployeeService employeeService;

    // Get all employees

    @GetMapping("/allemp")
    public List<Employee> getAllEmployees() {
        return employeeService.getAllEmployees();
    }

    @GetMapping("/getemp/{id}")
    public Employee getSingleEmployee(@PathVariable int id) {
        return employeeService.getSingleEmpInfo(id);
    }

    @PostMapping("/addemp")
    public Employee signUp(@RequestBody Employee emp) {
       Employee empData =  employeeService.registerEmployee(emp);
       return empData;
    }


    @PutMapping("/update-emp/{id}")
    public Employee updateEmp(@PathVariable int id, @RequestBody Employee emp) {

       Employee empData = employeeService.updateSingleEmployeeInfo(id, emp);
       return empData;
    }

    @DeleteMapping("/delete-emp/{id}")
    public ResponseEntity<String> deleteEmp(@PathVariable int id) {

        String message = employeeService.deleteEmployeeInfo(id);

        return new ResponseEntity<>("delete",HttpStatus.OK);
    }
}
