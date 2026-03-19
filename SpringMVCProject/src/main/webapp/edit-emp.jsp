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
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            margin: 60px auto;
            padding: 25px;
            background-color: white;
            border: 1px solid #ccc;
            border-radius: 8px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
        }

        table {
            width: 100%;
        }

        td {
            padding: 10px;
            text-align: left;
        }

        input[type="text"] {
            width: 95%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="submit"] {
            padding: 10px 18px;
            cursor: pointer;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<%
    Employee emp = (Employee) request.getAttribute("emp");
%>

<div class="container">
    <h2>Employee Detail</h2>

    <form action="/update-emp?id=<%=emp.getId()%>" method="post">
        <table>
            <tr>
                <td>Emp Id</td>
                <td>
                    <input type="text" name="empId" value="<%=emp.getEmpId()%>" readonly/>
                </td>
            </tr>

            <tr>
                <td>Emp Name</td>
                <td>
                    <input type="text" name="empName" value="<%=emp.getEmpName()%>" />
                </td>
            </tr>

            <tr>
                <td>Emp Email</td>
                <td>
                    <input type="text" name="empEmail" value="<%=emp.getEmpEmail()%>"/>
                </td>
            </tr>

            <tr>
                <td>Emp City</td>
                <td>
                    <input type="text" name="empCity" value="<%=emp.getEmpCity()%>" />
                </td>
            </tr>

            <tr>
                <td>Emp Contact Number</td>
                <td>
                    <input type="text" name="empContactNo" value="<%=emp.getEmpContactNo()%>"/>
                </td>
            </tr>

            <tr>
                <td colspan="2" style="text-align:center;">
                    <input type="submit" value="Update Employee" name="submit"/>
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>