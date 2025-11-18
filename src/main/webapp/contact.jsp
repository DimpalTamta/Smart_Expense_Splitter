<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    String username = (String) session.getAttribute("username");
    if(username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Us - Smart Expense Splitter</title>
    <style>
        body { font-family: Arial, sans-serif; margin:0; padding:0; background-color:#fff0f5; }
        .container { padding:50px; text-align:center; }
        h1 { color:#c0392b; }
        p { max-width:600px; margin:20px auto; font-size:18px; line-height:1.5; }
        a { text-decoration:none; color:white; background:#2980b9; padding:10px 20px; border-radius:5px; }
        a:hover { opacity:0.9; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Contact Us</h1>
        <p>
            Email: sparkle@expenseapp.com<br>
            Phone: +91-1234567890<br>
            Address: 123 Sparkle Street, Your City, India
        </p>
        <a href="home.jsp">Back to Home</a>
    </div>
</body>
</html>
