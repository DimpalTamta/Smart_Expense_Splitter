<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    String username = (String) session.getAttribute("username");
    if(username == null) {
        response.sendRedirect("login.jsp"); // redirect if not logged in
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Home - Smart Expense Splitter</title>
    <style>
        /* Full-page background */
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/home.png') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }

        /* Optional overlay for better readability */
        .overlay {
            position: absolute;
            top: 0;
            left: 0;
            height: 100%;
            width: 100%;
            background-color: rgba(0,0,0,0.4);
            z-index: -1;
        }

        /* Navigation bar at top */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background-color: rgba(0,0,0,0.7); /* darker for contrast */
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-sizing: border-box;
        }

        .navbar .logo {
            font-size: 28px;
            font-weight: bold;
            color: #f1c40f;
            white-space: nowrap;
        }

        .navbar .nav-links {
            display: flex;
            gap: 15px;
            flex-wrap: nowrap;
        }

        .navbar .nav-links a {
            color: #ffffff;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            transition: opacity 0.3s, transform 0.3s;
            padding: 8px 14px;
            background-color: rgba(0,0,0,0.3);
            border-radius: 5px;
        }

        .navbar .nav-links a.logout-btn {
            background-color: #e74c3c; /* red button for logout */
            color: white;
            font-weight: bold;
        }

        .navbar .nav-links a:hover {
            opacity: 0.9;
            transform: scale(1.05);
        }

        /* Center content */
        .main-content {
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }

        .main-content h1 {
            font-size: 48px;
            margin-bottom: 30px;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
        }

        .get-started-btn {
            padding: 18px 40px;
            font-size: 22px;
            background-color: #27ae60;
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: bold;
            transition: transform 0.2s, opacity 0.2s;
            box-shadow: 0 6px 15px rgba(0,0,0,0.3);
            text-decoration: none;
        }

        .get-started-btn:hover {
            transform: translateY(-3px);
            opacity: 0.9;
        }

        /* Responsive adjustment for smaller screens */
        @media screen and (max-width: 600px) {
            .navbar {
                flex-direction: column;
                padding: 10px 20px;
            }
            .navbar .nav-links {
                margin-top: 10px;
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="overlay"></div>

    <!-- Navigation bar -->
    <div class="navbar">
        <div class="logo">Smart Expense Splitter</div>
        <div class="nav-links">
            <a href="about.jsp">About Us</a>
            <a href="contact.jsp">Contact Us</a>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </div>

    <!-- Centered main content -->
    <div class="main-content">
        <h1>Welcome, <%= username %>!</h1>
        <a href="expenseSplitter.jsp" class="get-started-btn">Get Started</a>
    </div>
</body>
</html>
