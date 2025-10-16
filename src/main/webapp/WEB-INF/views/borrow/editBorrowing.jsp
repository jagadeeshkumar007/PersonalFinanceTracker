<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.*" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Borrowing</title>
    <style>
        :root {
            --primary-color: #3498db;
            --dark-color: #2c3e50;
            --border-radius: 8px;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
        }

        .main-content {
            margin-left: 250px; /* space for sidebar */
            padding: 20px;
            box-sizing: border-box;
        }

        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }

        .container {
            max-width: 500px;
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
        input[type="number"],
        input[type="date"] {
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

        .error-message {
            font-size: 13px;
            color: red;
            margin-top: -14px;
            margin-bottom: 10px;
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                padding: 15px;
            }

            .container {
                margin: 20px auto;
                padding: 20px;
            }

            .btn-submit {
                font-size: 14px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>

<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="page-header">
        Edit Borrowing
    </div>

    <div class="container">
        <%
            user = (User) request.getAttribute("user");
            Borrowing borrowing = (Borrowing) request.getAttribute("borrowing");
        %>

        <h2>User: <%= user.getName() %></h2>

        <form action="updateBorrowing" method="post" onsubmit="return validateBorrowingForm()">
            <input type="hidden" name="usr_id" value="<%= user.getId() %>" />
            <input type="hidden" name="borrowing_id" value="<%= borrowing.getBorrowing_id() %>" />

            <label>Lender Name:</label>
            <input type="text" name="lender_name" value="<%= borrowing.getLender_name() %>" required />
            <div class="error-message" id="errorLender"></div>

            <label>Amount:</label>
            <input type="number" id="amount" name="amount" step="0.01" value="<%= borrowing.getAmount() %>" required />
            <div class="error-message" id="errorAmount"></div>

            <label>Return Date:</label>
            <input type="date" name="amount_return_date" value="<%= borrowing.getAmount_return_date() %>" required />
            <div class="error-message" id="errorReturnDate"></div>

            <label>Monthly Interest to be Paid:</label>
            <input type="number" name="interest_to_be_paid_monthly" step="0.01"
                   value="<%= borrowing.getInterest_to_be_paid_monthly() %>" required />
            <div class="error-message" id="errorInterest"></div>

            <button type="submit" class="btn-submit">Update Borrowing</button>
        </form>
    </div>
</div>

<script>
    function validateBorrowingForm() {
        clearBorrowingErrors();
        const amount = parseFloat(document.getElementById('amount').value);
        let isValid = true;

        if (isNaN(amount) || amount <= 0) {
            showBorrowingError('errorAmount', 'Amount must be greater than 0.');
            isValid = false;
        }

        return isValid;
    }

    function showBorrowingError(fieldId, message) {
        const errorElement = document.getElementById(fieldId);
        errorElement.innerText = message;
        errorElement.style.color = 'red';
    }

    function clearBorrowingErrors() {
        const errorElements = document.querySelectorAll('.error-message');
        errorElements.forEach(el => el.innerText = '');
    }
</script>

</body>
</html>
