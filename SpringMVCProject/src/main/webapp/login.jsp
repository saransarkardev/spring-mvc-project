<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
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

        input[type="text"],
        input[type="password"] {
            width: 90%;
            padding: 8px;
            margin-top: 5px;
            margin-bottom: 15px;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 8px 15px;
            margin: 5px;
        }

        a {
            margin: 0 10px;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Welcome back</h2>
    <p>Sign in to continue to your account</p>

    <form action="login" method="post">
        <label for="user">User</label><br>
        <input type="text" name="user" id="user" placeholder="Enter your username"><br>

        <label for="password">Password</label><br>
        <input type="password" name="password" id="password" placeholder="Enter your password"><br>

        <input type="submit" value="Login">
        <input type="reset" value="Reset">
    </form>

    <br>

    <a href="register.html">Sign Up</a>
    <a href="forgotPassword.jsp">Forgot Password</a>
</div>

</body>
</html>