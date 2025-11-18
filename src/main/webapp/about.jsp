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
    <title>About Us - Smart Expense Splitter</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            /* Use context path to get the correct image path */
            background: url('images/about.png') no-repeat center center fixed;
            background-size: cover;
            color: #333;
        }

        .overlay {
            background-color: rgba(255,255,255,0.9); /* semi-transparent overlay for readability */
            padding: 50px 20px;
            min-height: 100vh;
        }

        /* About section */
        .about-section {
            text-align: center;
            padding: 50px;
        }

        .about-section h1 {
            font-size: 48px;
            color: #2980b9;
            margin-bottom: 20px;
        }

        .about-section p {
            font-size: 18px;
            line-height: 1.6;
            max-width: 800px;
            margin: 10px auto;
            color: #444;
        }

        h2 {
            text-align: center;
            margin-top: 40px;
            color:#8e44ad;
        }

        /* Team cards */
        .row {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin: 40px 0;
            gap: 30px;
        }

        .column {
            flex: 0 0 300px;
        }

        .card {
            background: rgba(255,255,255,0.95); /* slightly transparent for image effect */
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }

        .card img {
            width:100%;
            height: auto;
        }

        .container {
            padding: 20px;
            text-align: center;
        }

        .container h2 {
            margin: 10px 0;
            color: #2980b9;
        }

        .container .title {
            color:#555;
            font-size:16px;
            margin-bottom: 10px;
        }

        .container p {
            font-size: 14px;
            color:#666;
            margin: 5px 0;
        }

        .button {
            border:none;
            outline:none;
            padding:10px 20px;
            background:#8e44ad;
            color:white;
            border-radius:5px;
            cursor:pointer;
            font-weight:bold;
            transition: all 0.3s ease;
        }

        .button:hover {
            background:#9b59b6;
        }

        @media(max-width: 768px){
            .row {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>
<body>
    <div class="overlay">
        <!-- About section -->
        <div class="about-section">
            <h1>About Us</h1>
            <p>Smart Expense Splitter is a web application designed to make sharing expenses among friends, family, or colleagues easy and hassle-free. It automatically calculates each person’s share, keeps track of payments, and ensures transparency in all transactions.</p>
            <p>Resize the browser window to see that this page is fully responsive and works beautifully on desktops, tablets, and mobile devices.</p>
        </div>

        <!-- Team section -->
        <h2>Our Team</h2>
        <div class="row">
            <div class="column">
                <div class="card">
                    <img src="<%=request.getContextPath()%>/images/Dimpal.jpeg" alt="Dimpal Tamta">
                    <div class="container">
                        <h2>Dimpal Tamta</h2>
                        <p class="title">Developer & Database</p>
                        <p>Email: dimpal@example.com</p>
                        <p><button class="button">Contact</button></p>
                    </div>
                </div>
            </div>

            <div class="column">
                <div class="card">
                    <img src="<%=request.getContextPath()%>/images/siddhi.jpeg" alt="Siddhi Penkar">
                    <div class="container">
                        <h2>Siddhi Penkar</h2>
                        <p class="title">Developer</p>
                        <p>Email: siddhi@example.com</p>
                        <p><button class="button">Contact</button></p>
                    </div>
                </div>
            </div>

            <div class="column">
                <div class="card">
                    <img src="<%=request.getContextPath()%>/images/Shreya.jpeg" alt="Shreya Gaikwad">
                    <div class="container">
                        <h2>Shreya Gaikwad</h2>
                        <p class="title">Developer</p>
                        <p>Email: shreya@example.com</p>
                        <p><button class="button">Contact</button></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
