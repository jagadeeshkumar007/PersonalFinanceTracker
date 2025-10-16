<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.pft.model.Borrowing, com.pft.model.User" %>
<%@ include file="../sidebar.jsp" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Borrowings</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
        }

        .main-content {
            margin-left: 250px; /* sidebar width */
            padding: 20px;
            width: calc(100% - 250px);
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

        .btn-primary { background-color: var(--primary-color); }
        .btn-primary:hover { background-color: #2980b9; }

        .btn-success { background-color: var(--secondary-color); }
        .btn-success:hover { background-color: #27ae60; }

        .btn-warning { background-color: var(--warning-color); }
        .btn-warning:hover { background-color: #e67e22; }

        .btn-danger { background-color: var(--danger-color); }
        .btn-danger:hover { background-color: #c0392b; }

        .borrow-card {
            background-color: white;
            margin-bottom: 20px;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 20px;
        }

        .borrow-header {
            font-size: 20px;
            color: var(--dark-color);
            margin-bottom: 10px;
            font-weight: bold;
        }

        .borrow-detail {
            font-size: 14px;
            margin-bottom: 6px;
            color: #555;
        }

        .borrow-actions {
            margin-top: 15px;
        }

        form {
            display: inline-block;
        }
                .sidebar-collapsed body {
            padding-left: 0;
        }

        /* Toggle Button */
        .toggle-sidebar-btn {
            display: none;
        }
        
        /* Responsive adjustments */
          @media (max-width: 768px) {
            .main-content {
                margin-left: 0 auto;
            }
        }
        
@media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
                z-index: 1000;
            }

            .sidebar.show {
                transform: translateX(0);
            }

            .toggle-sidebar-btn {
                display: block;
                position: fixed;
                background-color: #3498db;
                color: #fff;
                border: none;
                border-radius: 5px;
                padding: 7px 8px;
                z-index: 1100;
                cursor: pointer;
                font-size: 18px;
            }

            body {
                padding-left: 0;
            }
        }

        
               @media (max-width: 768px) {
            .card {
                flex: 1 1 100%;
            }

            .action-buttons {
                text-align: center;
            }
        }
        @keyframes loading {
            0% {
                background-position: 200% 0;
            }
            100% {
                background-position: -200% 0;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                width: 100%;
                padding: 10px;
                margin-top:10px;
            }

            .btn {
                padding: 8px 12px;
                font-size: 13px;
            }

            .page-header {
                font-size: 20px;
            }
        }
    </style>
</head>
<body>
<button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>
<div class="main-content">
    <div class="page-header">
        Borrowings
    </div>

    <%
        user = (User) request.getAttribute("user");
        List<Borrowing> borrowings = (List<Borrowing>) request.getAttribute("borrowings");
    %>

    <!-- Add Borrowing Button -->
    <div class="form-container">
        <form action="borrow/createBorrowing" method="post">
            <input type="hidden" name="userId" value="<%= user.getId() %>"/>
            <button type="submit" class="btn btn-success">+ Add New Borrowing</button>
        </form>
    </div>

    <!-- Borrowing Cards -->
    <%
        for (Borrowing borrowing : borrowings) {
    %>
    <div class="borrow-card">
        <div class="borrow-header">Borrowing ID: <%= borrowing.getBorrowing_id() %></div>

        <div class="borrow-detail"><strong>Lender Name:</strong> <%= borrowing.getLender_name() %></div>
        <div class="borrow-detail"><strong>Amount:</strong> ₹<%= borrowing.getAmount() %></div>
        <div class="borrow-detail"><strong>Return Date:</strong> <%= borrowing.getAmount_return_date() %></div>
         <div class="borrow-detail"><strong>Amount to be Paid:</strong> ₹<%= borrowing.getAmount() - borrowing.getAmount_paid() %></div>

        <div class="borrow-actions">
            <form action="borrow/viewBorrowingDetails" method="get">
                <input type="hidden" name="borrowingId" value="<%= borrowing.getBorrowing_id() %>"/>
                <input type="hidden" name="userId" value="<%= user.getId() %>"/>
                <button type="submit" class="btn btn-primary">View Payments</button>
            </form>

            <form action="borrow/editBorrowing" method="post">
                <input type="hidden" name="borrowingId" value="<%= borrowing.getBorrowing_id() %>"/>
                <input type="hidden" name="userId" value="<%= user.getId() %>"/>
                <button type="submit" class="btn btn-warning">Edit Borrowing</button>
            </form>

            <form action="borrow/deleteBorrowing" method="post" onsubmit="return confirm('Are you sure you want to delete this borrowing?');">
                <input type="hidden" name="borrowingId" value="<%= borrowing.getBorrowing_id() %>"/>
                <button type="submit" class="btn btn-danger">Delete Borrowing</button>
            </form>
        </div>
    </div>
    <%
        }
    %>
</div>

</body>
<script>
function toggleSidebar() {
    document.querySelector('.sidebar').classList.toggle('show');
}
	
</script>
</html>
