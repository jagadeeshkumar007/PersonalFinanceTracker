<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.pft.model.Budget" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Budget Saved</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f9f9f9, #e9ecef);
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 60px;
        }
 
        .confirmation-box {
            background-color: white;
            padding: 30px 40px;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            text-align: center;
            animation: pop 0.5s ease;
        }
 
        h2 {
            color: #28a745;
            margin-bottom: 20px;
        }
 
        p {
            font-size: 16px;
            margin: 10px 0;
        }
 
        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            transition: background 0.3s;
        }
 
        .btn:hover {
            background-color: #0056b3;
        }
 
        @keyframes pop {
            0% { transform: scale(0.8); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
    </style>
</head>
<body>
 
<%
	Map<Integer, String> categoryMap = (Map<Integer, String>) request.getAttribute("categoryMap");
	
    Budget budget = (Budget) request.getAttribute("budget");
	System.out.println(budget.getCategoryId());
    if (budget != null) {
%>
    <div class="confirmation-box">
        <h2>Budget Saved Successfully!</h2>
        <p><strong>Category Name:</strong> <%= categoryMap.get(budget.getCategoryId()) %></p>
        <p><strong>Amount:</strong> ₹<%= budget.getAmount() %></p>
        <p><strong>Date:</strong> <%= budget.getMonth().toString() %></p>
 
        <a class="btn" href="/PersonalFinanceTracker/budgets">View All Budgets</a>
    </div>
<%
    } else {
%>
    <div class="confirmation-box">
        <h2>Oops! No budget data found.</h2>
        <a class="btn" href="addBudgetForm">Add a New Budget</a>
    </div>
<%
    }
%>
 
</body>
</html>
 