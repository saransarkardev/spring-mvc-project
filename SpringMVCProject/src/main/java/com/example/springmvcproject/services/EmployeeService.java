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

    public Employee getSingleEmpInfo(int id) {
        return employeeRepository.findById(id).get();
    }


    // Update Employee
    public Employee updateSingleEmployeeInfo(int id, Employee updatedEmployee) {

        Employee emp = employeeRepository.findById(id).get();

        emp.setEmpName(updatedEmployee.getEmpName());
        emp.setEmpEmail(updatedEmployee.getEmpEmail());
        emp.setEmpCity(updatedEmployee.getEmpCity());
        emp.setEmpContactNo(updatedEmployee.getEmpContactNo());

        employeeRepository.save(emp);

        return emp;
    }

    //Delete Employee
    public String deleteEmployeeInfo(int id) {
         employeeRepository.deleteById(id);

         String message = "Record Deleted";
         return message;
    }
}

