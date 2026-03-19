<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="com.example.springmvcproject.entity.Employee" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: #f5f5f5;
        }

        .table-container {
            text-align: center;
        }

        table {
            border-collapse: collapse;
            background-color: white;
        }

        td {
            padding: 10px 20px;
            border: 1px solid black;
        }

        h2 {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<%
    Employee emp = (Employee) request.getAttribute("emp");
%>

<div class="table-container">
    <h2>Employee Details</h2>
    <table>
        <tr>
            <td>EmployeeId</td>
            <td><%= emp.getEmpId() %></td>
        </tr>
        <tr>
            <td>Name</td>
            <td><%= emp.getEmpName() %></td>
        </tr>
        <tr>
            <td>EmployeeEmail</td>
            <td><%= emp.getEmpEmail() %></td>
        </tr>
        <tr>
            <td>EmployeeContactNumber</td>
            <td><%= emp.getEmpContactNo() %></td>
        </tr>
        <tr>
            <td>EmployeeCity</td>
            <td><%= emp.getEmpCity() %></td>
        </tr>
    </table>
</div>

</body>
</html>