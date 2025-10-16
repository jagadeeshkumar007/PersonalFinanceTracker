<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="com.pft.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="com.pft.model.BankAccount" %>
<%@ include file="../sidebar.jsp" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Loan</title>
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --danger-color: #e74c3c;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
            --border-radius: 8px;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
            display: flex;
        }

        .main-content {
            margin-left: 250px; /* Width of sidebar */
            padding: 20px;
            flex: 1;
        }

        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            border-radius: var(--border-radius);
        }

        .container {
            max-width: 600px;
            background-color: white;
            padding: 30px;
            margin: 30px auto;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: var(--dark-color);
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #444;
        }

        input[type="text"],
        input[type="number"],select {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: var(--border-radius);
            font-size: 14px;
        }

        .btn-submit {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 10px 18px;
            font-size: 16px;
            border-radius: var(--border-radius);
            cursor: pointer;
            width: 100%;
        }

        .btn-submit:hover {
            background-color: #2980b9;
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .main-content {
                margin-left: 0;
                padding: 10px;
            }

            .container {
                margin: 20px 10px;
            }
        }
    </style>
</head>
<body>

<div class="main-content">
    <div class="page-header">
        Add New Loan
    </div>

    <div class="container">
        <%
            user = (User) request.getAttribute("user");
        %>

        <h2>User: <%= user.getName() %></h2>

        <form action="saveLoan" method="post" onsubmit="return validateLoanForm()">
            <input type="hidden" name="usr_id" value="<%= user.getId() %>" />

            <div class="form-group">
                <label>Bank:</label>
                <select name="bank_name" required>
                <%
                	List<BankAccount> accounts = (List<BankAccount>) request.getAttribute("bankAccounts"); 
                if (accounts != null) {
                	for (BankAccount account : accounts) {
                    %>
                        <option value="<%= account.getAccName() %>">
                            <%= account.getAccName()  +"("+account.getAccId()+")"%>
                        </option>
                    <%
                            }
                }
                
                %>
                
                
                </select>
            </div>

            <div class="form-group">
                <label>Amount:</label>
                <input type="number" name="amount" id="amount" step="0.01" required/>
                <div id="amountError" style="color: red;"></div>
            </div>

            <div class="form-group">
                <label>Tenure Period (in months):</label>
                <input type="number" name="tenure_period" required/>
            </div>

            <div class="form-group">
                <label>Monthly Payment Amount:</label>
                <input type="number" name="amount_to_be_paid_monthly" step="0.01" required/>
            </div>

            <button type="submit" class="btn-submit">Submit Loan</button>
        </form>

        <script>
            function validateLoanForm() {
                let isValid = true;

                document.getElementById("amountError").innerText = "";

                const amount = parseFloat(document.getElementById("amount").value);
                if (isNaN(amount) || amount <= 0) {
                    document.getElementById("amountError").innerText = "Amount must be greater than 0.";
                    isValid = false;
                }

                return isValid;
            }
        </script>
    </div>
</div>

</body>
</html>
