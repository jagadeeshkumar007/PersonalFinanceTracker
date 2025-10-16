<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.pft.model.LendingReceivedPayment, com.pft.model.Lending" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Lending Details</title>
    <style>
        :root {
            --primary: #3498db;
            --danger: #e74c3c;
            --gray: #ecf0f1;
            --dark: #2c3e50;
            --radius: 8px;
            --sidebar-width: 250px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--gray);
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
            font-size: 2rem;
            font-weight: bold;
            color: var(--dark);
            margin-bottom: 30px;
            border-bottom: 3px solid var(--primary);
            padding-bottom: 10px;
        }

        .card {
            background: white;
            border-radius: var(--radius);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 20px 25px;
            margin-bottom: 30px;
        }

        .card h3 {
            margin-bottom: 15px;
            color: var(--dark);
        }

        .details-item {
            margin-bottom: 10px;
            font-size: 1rem;
            color: #555;
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 1rem;
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ccc;
        }

        th {
            background-color: var(--primary);
            color: white;
            text-align: left;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        /* Buttons */
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: var(--radius);
            cursor: pointer;
            color: white;
            font-weight: bold;
        }

        .btn-danger {
            background-color: var(--danger);
        }

        .btn-danger:hover {
            background-color: #c0392b;
        }

        input[type="submit"] {
            background-color: var(--primary);
            padding: 10px 20px;
            border: none;
            border-radius: var(--radius);
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        /* Form */
        form .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
        }

        input[type="date"],
        input[type="number"] {
            width: 100%;
            max-width: 300px;
            padding: 10px;
            border-radius: var(--radius);
            border: 1px solid #ccc;
            font-size: 1rem;
        }

        .error {
            color: var(--danger);
            font-size: 0.85rem;
            margin-top: 4px;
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
            }
        }
    </style>
</head>
<body>

<div id="sidebar">
    <%@ include file="../sidebar.jsp" %>
</div>

<div id="main-content">
    <div class="page-header">Lendings</div>

    <%
        int lendingId = Integer.parseInt(request.getParameter("lendingId"));
        int userId = Integer.parseInt(request.getParameter("userId"));
        Lending lending = (Lending) request.getAttribute("lending");
        List<LendingReceivedPayment> payments = (List<LendingReceivedPayment>) request.getAttribute("payments");
    %>

    <!-- Lending Details -->
    <div class="card">
        <h3>Lending Details for <%= lending.getBorrower_name() %></h3>
                    <div class="lending-detail"><strong>Amount:</strong> ₹<%= lending.getAmount() %></div>
        
        
        <div class="details-item"><strong>Amount Received:</strong> ₹<%= lending.getAmount_received() %></div>
        <div class="details-item"><strong>Expected Return Date:</strong> <%= lending.getExpected_return_date() %> </div>
        <div class="details-item"><strong>Monthly Received Amount:</strong> ₹<%= lending.getInterest_to_be_received_monthly() %></div>
    </div>

    <!-- Payment History -->
    <div class="card">
        <h3>Past Received Payments</h3>
        <table>
            <thead>
            <tr>
                <th>Payment ID</th>
                <th>Payment Date</th>
                <th>Amount Received</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <% for (LendingReceivedPayment payment : payments) { %>
                <tr>
                    <td><%= payment.getPayment_id() %></td>
                    <td><%= payment.getPayment_date() %></td>
                    <td>₹<%= payment.getAmount_received() %></td>
                    <td>
                        <form action="deletePayment" method="post" style="display:inline;">
                            <input type="hidden" name="paymentId" value="<%= payment.getPayment_id() %>">
                            <input type="hidden" name="lendingId" value="<%= lendingId %>">
                            <input type="hidden" name="userId" value="<%= userId %>">
                            <input type="submit" value="Delete" class="btn btn-danger">
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Add Payment -->
    <div class="card">
        <h3>Add New Received Payment</h3>
        <form action="addLendingPayment" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="lending_id" value="<%= lendingId %>">
            <input type="hidden" name="userId" value="<%= userId %>">

            <div class="form-group">
                <label for="paymentDate">Payment Date:</label>
                <input type="date" name="payment_date" id="paymentDate" required>
                <div class="error" id="dateError"></div>
            </div>

            <div class="form-group">
                <label for="amountReceived">Amount Received:</label>
                <input type="number" name="amount_received" id="amountReceived" step="0.01" required>
                <div class="error" id="amountError"></div>
            </div>

            <input type="submit" value="Add Payment">
        </form>
    </div>
</div>

<script>
    function validateForm() {
        let valid = true;
        const dateInput = document.getElementById("paymentDate");
        const amountInput = document.getElementById("amountReceived");

        const dateError = document.getElementById("dateError");
        const amountError = document.getElementById("amountError");

        dateError.innerText = "";
        amountError.innerText = "";

        if (!dateInput.value) {
            dateError.innerText = "Please select a date.";
            valid = false;
        } else {
            const today = new Date().toISOString().split("T")[0];
            if (dateInput.value > today) {
                dateError.innerText = "Date cannot be in the future.";
                valid = false;
            }
        }

        if (!amountInput.value || parseFloat(amountInput.value) <= 0) {
            amountError.innerText = "Enter a valid amount.";
            valid = false;
        }

        return valid;
    }
</script>

</body>
</html>
