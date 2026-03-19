package com.example.springmvcproject.controller;
import java.util.List;

import com.example.springmvcproject.entity.Employee;
import com.example.springmvcproject.services.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import com.example.springmvcproject.entity.Employee;
import com.example.springmvcproject.entity.UserEntity;
import com.example.springmvcproject.services.EmployeeService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@Controller
public class EmployeeController {
    @Autowired
    EmployeeService employeeService;

    @RequestMapping("/allemp")
    public String getAllEmployees(HttpServletRequest request) {

        List<Employee> listOfEmployees = employeeService.getAllEmployees();

        request.setAttribute("emplist", listOfEmployees);
        return "home.jsp";
    }

    @GetMapping("/addemp")
    public String createEmp() {
        return "register-emp.jsp";

    }

    @PostMapping("/addemp")
    public String addEmp(HttpServletRequest request) {
        System.out.println("Add Employee is Called");
        String empId = request.getParameter("empId");
        String empName = request.getParameter("empName");
        String empEmail = request.getParameter("empEmail");
        String empContact = request.getParameter("empContactNo");
        String empCity = request.getParameter("empCity");

        System.out.println("Emp Id : "+empId);
        System.out.println("Emp Name : "+empName+" Email : "+empEmail);
        System.out.println("Emp Contact : "+empContact+" City : "+empCity);

        Employee emp = new Employee();

        emp.setEmpId(empId);
        emp.setEmpName(empName);
        emp.setEmpEmail(empEmail);
        emp.setEmpCity(empCity);
        emp.setEmpContactNo(Long.parseLong(empContact));

        employeeService.registerEmployee(emp);


        List<Employee> listOfEmployees = employeeService.getAllEmployees();
        request.setAttribute("emplist", listOfEmployees);

        return "home.jsp";
    }

    @GetMapping("/view-emp")
    public String viewEmp(@RequestParam int id, HttpServletRequest request) {
        System.out.println("Id : "+ id);

        Employee emp = employeeService.getSingleEmpInfo(id);
        request.setAttribute("emp", emp);
        return "view-emp.jsp";
    }

    @GetMapping("/edit-emp")
    public String editEmp(@RequestParam int id, HttpServletRequest request) {

        Employee emp = employeeService.getSingleEmpInfo(id);

        request.setAttribute("emp", emp);

        return "edit-emp.jsp";
    }

    @PostMapping("/update-emp")
    public String updateEmp(@RequestParam int id, HttpServletRequest request) {

        System.out.println("Id : " + id);

        String empId = request.getParameter("empId");
        String empName = request.getParameter("empName");
        String empEmail = request.getParameter("empEmail");
        String empContactNo = request.getParameter("empContactNo");
        String empCity = request.getParameter("empCity");

        Employee employee = new Employee();
        employee.setEmpId(empId);
        employee.setEmpName(empName);
        employee.setEmpEmail(empEmail);
        employee.setEmpContactNo(Long.parseLong(empContactNo));
        employee.setEmpCity(empCity);


       Employee emp = employeeService.updateSingleEmployeeInfo(id, employee);

       List<Employee> listOfEmployees = employeeService.getAllEmployees();
       request.setAttribute("emplist", listOfEmployees);

       return "home.jsp";
    }

    @GetMapping("/delete-emp")
    public String deleteEmp(@RequestParam int id, HttpServletRequest request) {

        String message = employeeService.deleteEmployeeInfo(id);
        request.setAttribute("message", message);
        List<Employee> listOfEmployees = employeeService.getAllEmployees();
        request.setAttribute("emplist", listOfEmployees);
        return "home.jsp";

    }
}