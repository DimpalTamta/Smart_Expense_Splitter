<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Smart Expense Splitter</title>
    <style>
        body {
            margin:0; padding:0;
            font-family: Arial, sans-serif;
            background-color:#f2f2f2;
            display:flex; justify-content:center; align-items:center;
            height:100vh;
        }
        .register-container {
            background-color:white;
            padding:40px;
            border-radius:10px;
            box-shadow:0 0 15px rgba(0,0,0,0.3);
            width:350px;
        }
        h2 { text-align:center; color:#c0392b; }
        input[type=text], input[type=password], input[type=email] {
            width:100%; padding:10px; margin:10px 0; border-radius:5px; border:1px solid #ccc;
        }
        input[type=submit], .back-btn {
            width:100%; padding:10px; margin:10px 0; border:none; border-radius:5px;
            font-size:16px; cursor:pointer;
        }
        input[type=submit] { background-color:#c0392b; color:white; }
        .back-btn { background-color:#0a62b9; color:white; }
        input[type=submit]:hover, .back-btn:hover { opacity:0.9; }
        p { text-align:center; margin-top:10px; }
        a { text-decoration:none; color:#0a62b9; font-weight:bold; }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>
        <form action="RegisterServlet" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Register">
        </form>
        <form action="login.jsp" method="get">
            <input type="submit" value="Back to Login" class="back-btn">
        </form>
        <p>Already registered? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
