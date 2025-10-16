<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.pft.model.Lending, com.pft.model.User" %>
<%@ include file="../sidebar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Lendings</title>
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
            display: flex;
            flex-direction: row;
        }

        /* Main content aligned with sidebar */
        .main-content {
            margin-left: 250px; /* Match sidebar width */
            padding: 20px;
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
            margin-bottom: 20px;
        }

        .container {
            width: 100%;
            max-width: 1200px;
            margin: auto;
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

        .lending-card {
            background-color: white;
            margin-bottom: 20px;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 20px;
        }

        .lending-header {
            font-size: 20px;
            color: var(--dark-color);
            margin-bottom: 10px;
            font-weight: bold;
        }

        .lending-detail {
            font-size: 14px;
            margin-bottom: 6px;
            color: #555;
        }

        .lending-actions {
            margin-top: 15px;
        }

        form {
            display: inline-block;
        }

        .sidebar-collapsed body {
            padding-left: 0;
       }
    </style>
</head>
<body>
<button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>
<div class="main-content">
    <div class="page-header">
        Lendings
    </div>

    <div class="container">
        <%
            user = (User) request.getAttribute("user");
            List<Lending> lendings = (List<Lending>) request.getAttribute("lendings");
        %>

        <!-- Add Lending Button -->
        <div class="form-container">
            <form action="addLending" method="post">
                <input type="hidden" name="userId" value="<%= user.getId() %>"/>
                <button type="submit" class="btn btn-success">+ Add New Lending</button>
            </form>
        </div>

        <!-- Lending Cards -->
        <%
            for (Lending lending : lendings) {
        %>
        <div class="lending-card">
            <div class="lending-header"><%= lending.getBorrower_name() %></div>

            <div class="lending-detail"><strong>Lending ID:</strong> <%= lending.getLending_id() %></div>
            <div class="lending-detail"><strong>Amount:</strong> ₹<%= lending.getAmount() %></div>
            <div class="lending-detail"><strong>Expected Return Date:</strong> <%= lending.getExpected_return_date() %></div>
             <div class="lending-detail"><strong>Amount to be Received:</strong> ₹<%= lending.getAmount() - lending.getAmount_received() %></div>
            <!-- <div class="lending-detail"><strong>Monthly Receiving Interest:</strong> ₹<%= lending.getInterest_to_be_received_monthly() %></div> -->

            <div class="lending-actions">
                <form action="viewPayments" method="get">
                    <input type="hidden" name="lendingId" value="<%= lending.getLending_id() %>"/>
                    <input type="hidden" name="userId" value="<%= user.getId() %>"/>
                    <button type="submit" class="btn btn-primary">View Payments</button>
                </form>

                <form action="editLending" method="post">
                    <input type="hidden" name="lendingId" value="<%= lending.getLending_id() %>"/>
                    <input type="hidden" name="userId" value="<%= user.getId() %>"/>
                    <button type="submit" class="btn btn-warning">Edit Lending</button>
                </form>

                <form action="deleteLending" method="post" onsubmit="return confirm('Are you sure you want to delete this lending?');">
                    <input type="hidden" name="lendingId" value="<%= lending.getLending_id() %>"/>
                    <button type="submit" class="btn btn-danger">Delete Lending</button>
                </form>
            </div>
        </div>
        <%
            }
        %>
    </div>
</div>

</body>

<script>
function toggleSidebar() {
    document.querySelector('.sidebar').classList.toggle('show');
}

</script>
</html>
