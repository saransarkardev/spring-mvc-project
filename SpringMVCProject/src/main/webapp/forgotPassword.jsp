<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 350px;
            margin: 100px auto;
            padding: 25px;
            background-color: white;
            border: 1px solid #ccc;
            text-align: center;
        }

        table {
            width: 100%;
            margin-top: 15px;
        }

        td {
            padding: 8px;
            text-align: left;
        }

        input[type="password"] {
            width: 95%;
            padding: 8px;
        }

        input[type="submit"] {
            padding: 8px 15px;
            margin-top: 10px;
        }

        a {
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Reset Password</h2>

    <form action="resetpassword" method="post">
        <input type="hidden" name="email" value="${email}">

        <table>
            <tr>
                <td>New Password :</td>
                <td>
                    <input type="password" name="password" required>
                </td>
            </tr>

            <tr>
                <td>Confirm Password :</td>
                <td>
                    <input type="password" name="confirmpassword" required>
                </td>
            </tr>

            <tr>
                <td colspan="2" style="text-align:center;">
                    <input type="submit" value="Reset Password">
                </td>
            </tr>
        </table>
    </form>

    <br>
    <a href="login.jsp">Back to Login</a>
</div>

</body>
</html>