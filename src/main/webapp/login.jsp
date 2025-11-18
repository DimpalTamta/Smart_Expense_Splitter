<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Smart Expense Splitter</title>
    <style>
        body {
            margin:0; padding:0;
            font-family: Arial, sans-serif;
            background-color:#f2f2f2;
            display:flex; justify-content:center; align-items:center;
            height:100vh;
        }
        .login-container {
            background-color:white;
            padding:40px;
            border-radius:10px;
            box-shadow:0 0 15px rgba(0,0,0,0.3);
            width:350px;
        }
        h2 { text-align:center; color:#0a62b9; }
        input[type=text], input[type=password] {
            width:100%; padding:10px; margin:10px 0; border-radius:5px; border:1px solid #ccc;
        }
        input[type=submit], .register-btn {
            width:100%; padding:10px; margin:10px 0; border:none; border-radius:5px;
            background-color:#0a62b9; color:white; font-size:16px; cursor:pointer;
        }
        .register-btn { background-color:#c0392b; }
        input[type=submit]:hover, .register-btn:hover { opacity:0.9; }
        p { text-align:center; margin-top:10px; }
        a { text-decoration:none; color:#0a62b9; font-weight:bold; }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>
        <!-- Updated form action to include context path -->
        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Login">
        </form>
        <p>New user? <a href="register.jsp">Register here</a></p>
    </div>
</body>
</html>
