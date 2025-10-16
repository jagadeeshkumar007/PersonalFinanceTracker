<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Lending</title>
    <style>
        :root {
            --primary: #3498db;
            --dark: #2c3e50;
            --light: #f8f9fa;
            --white: #ffffff;
            --danger: #e74c3c;
            --radius: 8px;
            --sidebar-width: 250px;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--light);
            min-height: 100vh;
            display: flex;
        }

        /* Sidebar */
        #sidebar {
            width: var(--sidebar-width);
            background-color: var(--dark);
            color: white;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            padding: 20px;
            overflow-y: auto;
        }

        #sidebar a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: var(--radius);
            transition: background 0.2s;
        }

        #sidebar a:hover {
            background-color: var(--primary);
        }

        /* Main Content */
        #main-content {
            margin-left: var(--sidebar-width);
            padding: 30px;
            width: calc(100% - var(--sidebar-width));
        }

        .page-header {
            background-color: var(--dark);
            color: white;
            padding: 20px;
            font-size: 24px;
            font-weight: bold;
            border-radius: var(--radius);
            margin-bottom: 20px;
            text-align: center;
        }

        .container {
            max-width: 600px;
            background-color: var(--white);
            padding: 30px;
            margin: 0 auto;
            border-radius: var(--radius);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: var(--dark);
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"],
        input[type="number"],
        input[type="date"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: var(--radius);
            font-size: 14px;
        }

        .btn-submit {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 10px 18px;
            font-size: 16px;
            border-radius: var(--radius);
            cursor: pointer;
            width: 100%;
        }

        .btn-submit:hover {
            background-color: #2980b9;
        }

        .error {
            color: var(--danger);
            font-size: 0.85rem;
            margin-top: -14px;
            margin-bottom: 12px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            #sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }

            #main-content {
                margin-left: 0;
                width: 100%;
                padding: 20px;
            }

            .container {
                margin-top: 20px;
            }
        }
    </style>
</head>
<body>

<div id="sidebar">
    <%@ include file="../sidebar.jsp" %>
</div>

<div id="main-content">
    <div class="page-header">Edit Lending</div>

    <%
        user = (User) request.getAttribute("user");
        Lending lending = (Lending) request.getAttribute("lending");
    %>

    <div class="container">
        <h2>User: <%= user.getName() %></h2>

        <form action="updateLending" method="post" onsubmit="return validateUpdateLendingForm()">
            <input type="hidden" name="usr_id" value="<%= user.getId() %>" />
            <input type="hidden" name="lendingId" value="<%= lending.getLending_id() %>" />

            <label>Borrower Name:</label>
            <input type="text" name="borrower_name" value="<%= lending.getBorrower_name() %>" required />

            <label>Amount:</label>
            <input type="number" name="amount" id="amount" step="0.01" value="<%= lending.getAmount() %>" required />
            <div class="error" id="amountError"></div>

            <label>Expected Return Date:</label>
            <input type="date" name="expected_return_date" id="returnDate" value="<%= lending.getExpected_return_date() %>" required />
            <div class="error" id="dateError"></div>

            <label>Monthly Received Amount:</label>
            <input type="number" name="interest_to_be_received_monthly" step="0.01" value="<%= lending.getInterest_to_be_received_monthly() %>" required />

            <button type="submit" class="btn-submit">Update Lending</button>
        </form>
    </div>
</div>

<script>
    function validateUpdateLendingForm() {
        let isValid = true;

        // Clear previous errors
        document.getElementById("amountError").innerText = "";
        document.getElementById("dateError").innerText = "";

        const amount = parseFloat(document.getElementById("amount").value);
        const returnDate = new Date(document.getElementById("returnDate").value);
        const today = new Date();

        if (isNaN(amount) || amount <= 0) {
            document.getElementById("amountError").innerText = "Amount must be greater than 0.";
            isValid = false;
        }

        if (returnDate < today) {
            document.getElementById("dateError").innerText = "Expected return date cannot be in the past.";
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>
