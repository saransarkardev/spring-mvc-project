<%@ page language="java"
         import="java.util.List,com.example.springmvcproject.entity.Employee"
         contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 30px;
            background-color: #f5f5f5;
            text-align: center;
        }

        .container {
            width: 90%;
            margin: auto;
        }

        table {
            margin: 20px auto;
            border-collapse: collapse;
            background-color: white;
        }

        th, td {
            padding: 10px 15px;
            border: 1px solid black;
            text-align: center;
        }

        a {
            text-decoration: none;
            margin: 0 8px;
        }
        .add-btn {
            width: 90%;
            padding: 8px;
            margin-top: 5px;
            margin-bottom: 15px;
        }

        .add-btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Welcome to Home Page!</h2>
    <p>You're logged in. What would you like to do next?</p>

    <button class="add-btn">
    <a href="addemp">Add a new Employee</a>
    </button>
    
    <br><br>

    <h3>All Employees</h3>

    <%
        List<Employee> employees = (List<Employee>) request.getAttribute("emplist");
    %>

    <table>
        <tr>
            <th>Id</th>
            <th>EmpId</th>
            <th>Name</th>
            <th>Email</th>
            <th>Contact No</th>
            <th>City</th>
            <th>View Action</th>
            <th>Edit Action</th>
            <th>Delete Action</th>
        </tr>

        <% if (employees != null && !employees.isEmpty()) {
            for (Employee emp : employees) { %>
        <tr>
            <td><%= emp.getId() %></td>
            <td><%= emp.getEmpId() %></td>
            <td><%= emp.getEmpName() %></td>
            <td><%= emp.getEmpEmail() %></td>
            <td><%= emp.getEmpContactNo() %></td>
            <td><%= emp.getEmpCity() %></td>
            <td><a href="/view-emp?id=<%=emp.getId()%>">View</a></td>
            <td><a href="/edit-emp?id=<%=emp.getId()%>">Edit</a></td>
            <td><a href="/delete-emp?id=<%=emp.getId()%>">Delete</a></td>
        </tr>
        <% }
        } else { %>
        <tr>
            <td colspan="9">No employees found.</td>
        </tr>
        <% } %>
    </table>

    <br>

    <a href="#">Profile</a>
    <a href="#">Settings</a>
    <a href="login.jsp">Logout</a>
</div>

</body>
</html>