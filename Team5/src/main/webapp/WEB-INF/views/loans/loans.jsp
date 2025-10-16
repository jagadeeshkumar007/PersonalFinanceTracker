<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="java.util.*, com.pft.model.Loan, com.pft.model.User" %>
<%@ include file="../sidebar.jsp" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Loans</title>
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
            --border-radius: 8px;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f8f9fa;
            padding-left: 250px; /* space for sidebar */
        }

        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        .form-container {
            background-color: white;
            padding: 15px;
            margin-bottom: 30px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            border-radius: var(--border-radius);
            text-align: right;
        }

        .btn {
            padding: 10px 18px;
            border-radius: var(--border-radius);
            border: none;
            font-size: 14px;
            cursor: pointer;
            color: white;
            transition: 0.3s;
            margin: 4px;
        }

        .btn-primary {
            background-color: var(--primary-color);
        }

        .btn-primary:hover {
            background-color: #2980b9;
        }

        .btn-success {
            background-color: var(--secondary-color);
        }

        .btn-success:hover {
            background-color: #27ae60;
        }

        .btn-warning {
            background-color: var(--warning-color);
        }

        .btn-warning:hover {
            background-color: #e67e22;
        }

        .btn-danger {
            background-color: var(--danger-color);
        }

        .btn-danger:hover {
            background-color: #c0392b;
        }

        .loan-card {
            background-color: white;
            margin-bottom: 20px;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 20px;
        }

        .loan-header {
            font-size: 20px;
            color: var(--dark-color);
            margin-bottom: 10px;
            font-weight: bold;
        }

        .loan-detail {
            font-size: 14px;
            margin-bottom: 6px;
            color: #555;
        }

        .loan-actions {
            margin-top: 15px;
        }

        form {
            display: inline-block;
        }

        /* Responsive Styling */
        @media (max-width: 768px) {
            body {
                padding-left: 0;
            }

            .sidebar {
                position: static;
                width: 100%;
                height: auto;
            }

            .container {
                width: 100%;
                padding: 15px;
            }

            .btn {
                padding: 8px 12px;
                font-size: 13px;
            }

            .loan-card {
                padding: 15px;
            }

            .page-header {
                font-size: 20px;
                padding: 15px;
            }
        }
    </style>
</head>
<body>

<div class="page-header">
    Loans
</div>

<div class="container">
    <%
        user = (User) request.getAttribute("user");
        List<Loan> loans = (List<Loan>) request.getAttribute("loans");
    %>

    <!-- Add Loan Button -->
    <div class="form-container">
        <form action="addLoan" method="post">
            <input type="hidden" name="userId" value="<%=user.getId()%>"/>
            <button type="submit" class="btn btn-success">+ Add New Loan</button>
        </form>
    </div>

    <!-- Loan Cards -->
    <%
        for (Loan loan : loans) {
    %>
    <div class="loan-card">
        <div class="loan-header"><%= loan.getBank_name() %></div>

        <div class="loan-detail"><strong>Loan ID:</strong> <%= loan.getLoan_id() %></div>
        <div class="loan-detail"><strong>Amount:</strong> ₹<%= loan.getAmount() %></div>
        <div class="loan-detail"><strong>Amount to be Paid:</strong> ₹<%= loan.getAmount() - loan.getAmount_paid() %></div>
        <div class="loan-detail"><strong>Tenure:</strong> <%= loan.getTenure_period() %> months</div>
        <div class="loan-detail"><strong>Monthly Payment:</strong> ₹<%= loan.getAmount_to_be_paid_monthly() %></div>

        <div class="loan-actions">
            <form action="viewPayments" method="get">
                <input type="hidden" name="loanId" value="<%=loan.getLoan_id()%>"/>
                <input type="hidden" name="userId" value="<%=user.getId()%>"/>
                <button type="submit" class="btn btn-primary">View Payments</button>
            </form>

            <form action="editLoan" method="post">
                <input type="hidden" name="loanId" value="<%=loan.getLoan_id()%>"/>
                <input type="hidden" name="userId" value="<%=user.getId()%>"/>
                <button type="submit" class="btn btn-warning">Edit Loans</button>
            </form>

            <form action="deleteLoan" method="post" onsubmit="return confirm('Are you sure you want to delete this loan?');">
                <input type="hidden" name="loanId" value="<%=loan.getLoan_id()%>"/>
                <button type="submit" class="btn btn-danger">Delete Loans</button>
            </form>
        </div>
    </div>
    <%
        }
    %>
</div>

</body>
</html>
