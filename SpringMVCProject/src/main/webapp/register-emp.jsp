<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register Employee</title>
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

        input[type="text"],
        input[type="email"],
        input[type="number"] {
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

<div class="container">
    <h2>Add New Employee</h2>

    <form action="/addemp" method="post">
        <table>
            <tr>
                <td>Employee ID:</td>
                <td><input type="text" name="empId" required></td>
            </tr>

            <tr>
                <td>Name:</td>
                <td><input type="text" name="empName" required></td>
            </tr>

            <tr>
                <td>Email:</td>
                <td><input type="email" name="empEmail" required></td>
            </tr>

            <tr>
                <td>Contact No:</td>
                <td><input type="number" name="empContactNo" required></td>
            </tr>

            <tr>
                <td>City:</td>
                <td><input type="text" name="empCity" required></td>
            </tr>

            <tr>
                <td colspan="2" style="text-align:center;">
                    <input type="submit" value="Register Employee">
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>