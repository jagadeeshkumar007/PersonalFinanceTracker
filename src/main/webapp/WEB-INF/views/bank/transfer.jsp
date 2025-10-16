<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.BankAccount" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fund Transfer</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #333;
        }

        .container {
            width: 80%;
            max-width: 800px;
            margin: auto;
            padding: 40px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        select, input[type="number"], input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            font-size: 16px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        .btn {
            background-color: #3498db;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            text-decoration: none;
        }

        .btn:hover {
            background-color: #2980b9;
        }

        /* Card Styling for Transaction Details */
        .transaction-card {
            background-color: #fff;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }

        .transaction-card p {
            margin: 10px 0;
        }

        .transaction-card .amount {
            font-size: 24px;
            font-weight: bold;
            color: #2980b9;
        }

        .message-box {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 6px;
            font-size: 18px;
            text-align: center;
            font-weight: bold;
            margin-top: 20px;
        }

        .success {
            background-color: #2ecc71;
            color: white;
            border: 1px solid #27ae60;
        }

        .error {
            background-color: #e74c3c;
            color: white;
            border: 1px solid #c0392b;
        }
    </style>
</head>
<body>
 <div style="text-align: right; margin-top: 20px; margin-bottom: 20px; ">
        <a href="bankAccounts" class="btn">Goto Bank Accounts</a>
    </div>
<div class="container">
    <h2>Fund Transfer</h2>

    <!-- Fund Transfer Form -->
    <form id="transferForm" action="transfer" method="POST">
        <label for="fromAccountId">From Account</label>
        <select name="fromAccountId" id="fromAccountId" required>
            <%
                List<BankAccount> bankAccounts = (List<BankAccount>) request.getAttribute("accounts");
                for (BankAccount account : bankAccounts) {
            %>
                <option value="<%= account.getAccId() %>"><%= account.getAccName() +"("+account.getAccId()+")" %></option>
            <% } %>
        </select>

        <label for="toAccountId">To Account</label>
        <select name="toAccountId" id="toAccountId" required>
            <%
                for (BankAccount account : bankAccounts) {
            %>
                <option value="<%= account.getAccId() %>"><%= account.getAccName() +"("+account.getAccId()+")" %></option>
            <% } %>
        </select>

        <label for="amount">Amount</label>
        <input type="number" name="amount" id="amount" required min="0" />

        <input type="submit" class="btn" value="Transfer" />
    </form>

    <!-- Transaction Details Card -->
    <%
        String message = (String) request.getAttribute("message");
        String fromAccountName = (String) request.getAttribute("fromAccountName");
        String toAccountName = (String) request.getAttribute("toAccountName");
        Double amount = (Double) request.getAttribute("amount");

        if (message != null) {
            String messageClass = message.equals("Transfer successful!") ? "success" : "error";
    %>
        <div class="transaction-card">
            <p><strong>Transfer Details:</strong></p>
            <p>From Account: <%= fromAccountName %></p>
            <p>To Account: <%= toAccountName %></p>
            <p class="amount">Amount: ₹<%= String.format("%.2f", amount) %></p>

            <!-- Success or Failure Message -->
            <div class="message-box <%= messageClass %>">
                <%= message %>
            </div>
        </div>
    <%
        }
    %>
</div>

</body>
</html>
