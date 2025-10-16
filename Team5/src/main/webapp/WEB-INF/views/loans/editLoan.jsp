<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.*" %>
<%@ include file="../sidebar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Loan</title>
    <style>
        :root {
            --primary-color: #3498db;
            --danger-color: #e74c3c;
            --dark-color: #2c3e50;
            --border-radius: 8px;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
            display: flex;
            flex-direction: row;
        }

        /* Sidebar is assumed styled in sidebar.jsp */

        .main-content {
            margin-left: 250px; /* Adjust to match sidebar width */
            padding: 30px;
            width: calc(100% - 250px);
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                width: 100%;
                padding: 15px;
            }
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
        }

        input[type="text"],
        input[type="number"] {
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

        .error-text {
            color: var(--danger-color);
            font-size: 13px;
            margin-top: -14px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<div class="main-content">

    <div class="page-header">Edit Loan</div>

    <div class="container">
        <%
            user = (User) request.getAttribute("user");
            Loan loan = (Loan) request.getAttribute("loan");
        %>

        <h2>User: <%= user.getName() %></h2>

        <form action="updateLoan" method="post" onsubmit="return validateLoanForm()">
            <input type="hidden" name="usr_id" value="<%= user.getId() %>"/>
            <input type="hidden" name="loanId" value="<%= loan.getLoan_id() %>"/>

            <label for="bank_name">Bank Name:</label>
            <input type="text" name="bank_name" id="bank_name" value="<%= loan.getBank_name() %>" required/>

            <label for="amount">Amount:</label>
            <input type="number" name="amount" id="amount" step="0.01" value="<%= loan.getAmount() %>" required/>
            <div id="amountError" class="error-text"></div>

            <label for="tenure_period">Tenure Period (in months):</label>
            <input type="number" name="tenure_period" id="tenure_period" value="<%= loan.getTenure_period() %>" required/>

            <label for="monthly_payment">Monthly Payment Amount:</label>
            <input type="number" name="amount_to_be_paid_monthly" id="monthly_payment"
                   step="0.01" value="<%= loan.getAmount_to_be_paid_monthly() %>" required/>

            <button type="submit" class="btn-submit">Update Loan</button>
        </form>
    </div>

</div>

<script>
    function validateLoanForm() {
        let isValid = true;
        const amountField = document.getElementById("amount");
        const amountError = document.getElementById("amountError");

        amountError.innerText = "";

        const amount = parseFloat(amountField.value);
        if (isNaN(amount) || amount <= 0) {
            amountError.innerText = "Amount must be greater than 0.";
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>
