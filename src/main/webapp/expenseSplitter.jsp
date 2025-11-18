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
    <title>Expense Splitter - Smart Expense Splitter</title>
    <style>
        /* Reset and fonts */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            margin: 0;
            padding: 0;
        }

        /* Main container */
        .container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2980b9;
            margin-bottom: 30px;
        }

        /* Input fields */
        .input-group {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin-bottom: 20px;
            gap: 10px;
        }

        .input-group input[type=text], 
        .input-group input[type=number] {
            flex: 1 1 200px;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        /* Buttons */
        .input-group button {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            background: #27ae60;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .input-group button:hover {
            background: #2ecc71;
        }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #2980b9;
            color: white;
            font-weight: 600;
        }

        tr:hover {
            background: #f1f1f1;
        }

        /* Output box */
        #output {
            margin-top: 20px;
            background: #f7f9fc;
            padding: 20px;
            border-radius: 10px;
            box-shadow: inset 0 3px 10px rgba(0,0,0,0.05);
        }

        #output h3 {
            color: #34495e;
        }

        #output ul li {
            margin: 5px 0;
            font-size: 16px;
        }

        /* Back button */
        .back {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 25px;
            border-radius: 8px;
            background: #c0392b;
            color: white;
            text-decoration: none;
            transition: 0.3s ease;
        }

        .back:hover {
            background: #e74c3c;
        }

        /* Responsive adjustments */
        @media(max-width: 600px){
            .input-group {
                flex-direction: column;
                gap: 15px;
            }
        }
    </style>
    <script>
        let participants = [];
        let amounts = [];

        function addExpense() {
            let name = document.getElementById("name").value.trim();
            let amount = parseFloat(document.getElementById("amount").value);
            if(name && !isNaN(amount) && amount >= 0){
                participants.push(name);
                amounts.push(amount);
                updateTable();
                document.getElementById("name").value="";
                document.getElementById("amount").value="";
            } else {
                alert("Please enter a valid name and amount (>=0).");
            }
        }

        function updateTable() {
            let table = document.getElementById("expenseTable");
            table.innerHTML = "<tr><th>Name</th><th>Amount</th></tr>";
            for(let i=0;i<participants.length;i++){
                table.innerHTML += "<tr><td>"+participants[i]+"</td><td>"+amounts[i].toFixed(2)+"</td></tr>";
            }
        }

        function calculateSplit() {
            if(participants.length===0){ 
                alert("Add participants first"); 
                return; 
            }
            let total = amounts.reduce((a,b)=>a+b,0);
            let perPerson = total / participants.length;
            let output = "<h3>Total Expenses: ₹"+total.toFixed(2)+"</h3>";
            output += "<h3>Each Person Pays: ₹"+perPerson.toFixed(2)+"</h3><ul>";
            for(let i=0;i<participants.length;i++){
                let diff = amounts[i]-perPerson;
                output += "<li>"+participants[i]+" needs to <strong>"+(diff>0?"receive ":"pay ")+"₹"+Math.abs(diff).toFixed(2)+"</strong></li>";
            }
            output += "</ul>";
            document.getElementById("output").innerHTML = output;
        }
    </script>
</head>
<body>
    <div class="container">
        <h2>Welcome, <%=username%>! Manage Your Expenses</h2>
        <div class="input-group">
            <input type="text" id="name" placeholder="Participant Name">
            <input type="number" id="amount" placeholder="Amount">
            <button onclick="addExpense()">Add</button>
            <button onclick="calculateSplit()">Calculate Split</button>
        </div>
        <table id="expenseTable">
            <tr><th>Name</th><th>Amount</th></tr>
        </table>
        <div id="output"></div>
        <a href="home.jsp" class="back">Back to Home</a>
    </div>
</body>
</html>
