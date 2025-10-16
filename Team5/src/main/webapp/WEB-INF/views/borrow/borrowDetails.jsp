<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.pft.model.BorrowingPayment, com.pft.model.Borrowing" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Borrowing Details</title>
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
        }

        .main-content {
            margin-left: 250px; /* width of sidebar */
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
            width: 90%;
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        .details-card {
            background-color: white;
            padding: 20px;
            margin-bottom: 30px;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        .details-header {
            font-size: 20px;
            color: var(--dark-color);
            margin-bottom: 10px;
            font-weight: bold;
        }

        .details-item {
            font-size: 14px;
            margin-bottom: 8px;
            color: #555;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f1f1f1;
            color: var(--dark-color);
        }

        td {
            color: #555;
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

        .btn-danger {
            background-color: var(--danger-color);
        }

        .btn-danger:hover {
            background-color: #c0392b;
        }

        form {
            display: inline-block;
        }

        .form-group {
            margin-bottom: 15px;
        }

        input[type="date"], input[type="number"] {
            padding: 8px;
            width: 200px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: var(--border-radius);
            font-size: 14px;
        }

        input[type="submit"], button[type="submit"] {
            padding: 10px 18px;
            background-color: var(--primary-color);
            border: none;
            color: white;
            cursor: pointer;
            font-size: 14px;
            border-radius: var(--border-radius);
        }

        input[type="submit"]:hover, button[type="submit"]:hover {
            background-color: #2980b9;
        }

        .error-message {
            font-size: 13px;
            color: red;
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

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                padding: 10px;
            }

            .details-card {
                padding: 15px;
            }

            .btn {
                padding: 8px 12px;
                font-size: 13px;
            }

            input[type="date"], input[type="number"] {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<%@ include file="../sidebar.jsp" %>
<button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>
<div class="main-content">

    <div class="page-header">
        Borrowings
    </div>

    <div class="container">
        <%
            Borrowing borrowing = (Borrowing) request.getAttribute("borrowing");
            List<BorrowingPayment> payments = (List<BorrowingPayment>) request.getAttribute("borrowingPayments");
        %>

        <!-- Borrowing Details -->
        <div class="details-card">
            <div class="details-header">Borrowing Details from <%= borrowing.getLender_name() %> (ID: <%= borrowing.getBorrowing_id() %>)</div>
             <div class="borrow-detail"><strong>Amount:</strong> ₹<%= borrowing.getAmount() %></div>
            
            <div class="details-item"><strong>Amount Paid:</strong> ₹<%= borrowing.getAmount_paid()  %></div>
            <div class="details-item"><strong>Return Date:</strong> <%= borrowing.getAmount_return_date() %></div>
            <div class="details-item"><strong>Monthly Interest:</strong> ₹<%= borrowing.getInterest_to_be_paid_monthly() %></div>
        </div>

        <!-- Past Payments -->
        <div class="details-card">
            <h3>Past Payments</h3>
            <table>
                <tr>
                    <th>Payment ID</th>
                    <th>Payment Date</th>
                    <th>Amount Paid</th>
                    <th>Action</th>
                </tr>
                <%
                    for (BorrowingPayment payment : payments) {
                %>
                <tr>
                    <td><%= payment.getBorrowpayment_id() %></td>
                    <td><%= payment.getPayment_date() %></td>
                    <td>₹<%= payment.getAmount_paid() %></td>
                    <td>
                        <form action="deleteBorrowingPayment" method="post" onsubmit="return confirm('Are you sure you want to delete this payment?');">
                            <input type="hidden" name="borrowpaymentId" value="<%= payment.getBorrowpayment_id() %>"/>
                            <input type="hidden" name="borrowingId" value="<%= borrowing.getBorrowing_id() %>"/>
                            <input type="hidden" name="userId" value="<%= borrowing.getUsr_id() %>"/>
                            <input type="submit" class="btn btn-danger" value="Delete"/>
                        </form>
                    </td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>

        <!-- Add Payment -->
        <div class="details-card">
            <h3>Add New Payment</h3>
            <form action="addBorrowingPayment" method="post" onsubmit="return validatePaymentForm()">
                <input type="hidden" name="borrowing_id" value="<%= borrowing.getBorrowing_id() %>"/>
                <input type="hidden" name="usr_id" value="<%= borrowing.getUsr_id() %>"/>
                <input type="hidden" name="lender_name" value="<%= borrowing.getLender_name() %>"/>

                <div class="form-group">
                <label for="paymentDate">Payment Date:</label>
                <input type="date" name="payment_date" id="paymentDate" required>
                <div class="error" id="dateError"></div>
            </div>
                <div class="form-group">
                    <label>Amount Paid:</label><br/>
                    <input type="number" name="amount_paid" step="0.01" required/>
                    <div class="error-message" id="errorAmountPaid"></div>
                </div>

                <button type="submit">Add Payment</button>
            </form>
        </div>

    </div>
</div>

<script>
function toggleSidebar() {
    document.querySelector('.sidebar').classList.toggle('show');
}
    function validatePaymentForm() {
        clearPaymentErrors();
        const amountPaid = parseFloat(document.querySelector('[name="amount_paid"]').value);
        let isValid = true;

        if (isNaN(amountPaid) || amountPaid <= 0) {
            showPaymentError('errorAmountPaid', 'Amount paid must be greater than 0.');
            isValid = false;
        }

        return isValid;
    }

    function showPaymentError(fieldId, message) {
        const errorElement = document.getElementById(fieldId);
        errorElement.innerText = message;
        errorElement.style.color = 'red';
    }

    function clearPaymentErrors() {
        const errorElements = document.querySelectorAll('.error-message');
        errorElements.forEach(el => {
            el.innerText = '';
            el.style.color = '';
        });
    }
</script>

</body>
</html>
