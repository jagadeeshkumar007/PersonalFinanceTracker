<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page
	import="java.util.*, com.pft.model.LoanPayment, com.pft.model.Loan"%>
<%@ include file="../sidebar.jsp"%>
<html>
<head>
<meta charset="UTF-8">
<title>Loan Details</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
:root {
	--primary-color: #3498db;
	--danger-color: #e74c3c;
	--dark-color: #2c3e50;
	--light-color: #f8f9fa;
	--border-radius: 8px;
}

* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: 'Segoe UI', sans-serif;
	background-color: var(--light-color);
}

.main-content {
	margin-left: 250px; /* Same as sidebar width */
	padding: 20px;
	background-color: #f4f4f4;
	min-height: 100vh;
}

.page-header {
	background-color: var(--dark-color);
	color: white;
	padding: 20px;
	font-size: 24px;
	font-weight: bold;
	text-align: center;
	border-radius: var(--border-radius);
	margin-bottom: 20px;
}

.container {
	max-width: 1000px;
	margin: auto;
}

.details-card {
	background-color: white;
	padding: 20px;
	margin-bottom: 25px;
	border-radius: var(--border-radius);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.details-header {
	font-size: 20px;
	color: var(--dark-color);
	margin-bottom: 12px;
	font-weight: bold;
}

.details-item {
	font-size: 15px;
	margin-bottom: 6px;
	color: #333;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 15px;
}

th, td {
	border: 1px solid #ddd;
	padding: 10px;
	font-size: 14px;
}

th {
	background-color: var(--light-color);
	color: var(--dark-color);
}

.btn {
	padding: 8px 14px;
	border-radius: var(--border-radius);
	font-size: 14px;
	cursor: pointer;
	border: none;
	color: white;
	margin-top: 5px;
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

.form-group {
	margin-bottom: 15px;
}

input[type="date"], input[type="number"] {
	width: 250px;
	padding: 8px;
	font-size: 14px;
	border: 1px solid #ccc;
	border-radius: var(--border-radius);
}

.error {
	color: red;
	font-size: 13px;
}

@media ( max-width : 768px) {
	.sidebar {
		position: relative;
		width: 100%;
		height: auto;
	}
	.main-content {
		margin-left: 0;
		padding: 15px;
	}
	input[type="date"], input[type="number"], .btn {
		width: 100%;
	}
}
</style>
</head>
<body>
	<div class="main-content">
		<div class="page-header">Loans</div>

		<div class="container">
			<%
            int loanId = Integer.parseInt(request.getParameter("loanId"));
            int userId = Integer.parseInt(request.getParameter("userId"));
            Loan loan = (Loan) request.getAttribute("loan");
            List<LoanPayment> payments = (List<LoanPayment>) request.getAttribute("payments");
        %>

			<!-- Loan Info -->
			<div class="details-card">
				<div class="details-header">
					Loan from
					<%= loan.getBank_name() %>
					(ID:
					<%= loanId %>)
				</div>
				<div class="loan-detail">
					<strong>Amount:</strong> ₹<%= loan.getAmount() %></div>

				<div class="details-item">
					<strong>Amount Paid:</strong> ₹<%= loan.getAmount_paid() %></div>
				<div class="details-item">
					<strong>Tenure:</strong>
					<%= loan.getTenure_period() %>
					months
				</div>
				<div class="details-item">
					<strong>Monthly Payment:</strong> ₹<%= loan.getAmount_to_be_paid_monthly() %></div>
			</div>

			<!-- Payment History -->
			<div class="details-card">
				<h3>Past Payments</h3>
				<table>
					<thead>
						<tr>
							<th>Payment ID</th>
							<th>Date</th>
							<th>Amount</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
						<%
                    for (LoanPayment payment : payments) {
                %>
						<tr>
							<td><%= payment.getPayment_id() %></td>
							<td><%= payment.getPayment_date() %></td>
							<td>₹<%= payment.getAmount_paid() %></td>
							<td>
								<form action="deletePayment" method="post"
									onsubmit="return confirm('Delete this payment?');"
									style="display: inline;">
									<input type="hidden" name="paymentId"
										value="<%= payment.getPayment_id() %>" /> <input type="hidden"
										name="loanId" value="<%= loanId %>" /> <input type="hidden"
										name="userId" value="<%= userId %>" /> <input type="submit"
										class="btn btn-danger" value="Delete" />
								</form>
							</td>
						</tr>
						<%
                    }
                %>
					</tbody>
				</table>
			</div>

			<!-- Add Payment -->
			<div class="details-card">
				<h3>Add New Payment</h3>
				<form action="addLoanPayment" method="post"
					onsubmit="return validateLoanPaymentForm()">
					<input type="hidden" name="loan_id" value="<%= loanId %>" /> <input
						type="hidden" name="userId" value="<%= userId %>" /> <input
						type="hidden" name="bank_name" value="<%= loan.getBank_name() %>" />

					<div class="form-group">
						<label for="payment_date">Payment Date:</label> <input type="date"
							name="payment_date" id="payment_date" required />
						<div id="dateError" class="error"></div>
					</div>

					<div class="form-group">
						<label for="amount_paid">Amount Paid:</label> <input type="number"
							step="0.01" name="amount_paid" id="amount_paid" required />
						<div id="amountError" class="error"></div>
					</div>

					<button type="submit" class="btn btn-primary">Add Payment</button>
				</form>
			</div>
		</div>
	</div>

	<script>
    function validateLoanPaymentForm() {
        let isValid = true;

        const date = new Date(document.getElementById("payment_date").value);
        const today = new Date();

        const amount = parseFloat(document.getElementById("amount_paid").value);
        const dateError = document.getElementById("dateError");
        const amountError = document.getElementById("amountError");

        dateError.innerText = "";
        amountError.innerText = "";

        if (!date || date > today) {
            dateError.innerText = "Date cannot be in the future.";
            isValid = false;
        }

        if (isNaN(amount) || amount <= 0) {
            amountError.innerText = "Amount must be greater than zero.";
            isValid = false;
        }

        return isValid;
    }
</script>
</body>
</html>
