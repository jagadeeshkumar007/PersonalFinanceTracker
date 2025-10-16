<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="com.pft.model.User"%>
<%@ include file="../sidebar.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<title>Add Lending</title>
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
input[type="number"],
input[type="date"],
select {
    width: 100%;
    padding: 10px;
    margin-bottom: 18px;
    border: 1px solid #ccc;
    border-radius: var(--border-radius);
    font-size: 14px;
    box-sizing: border-box;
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
		<div>
			<div class="page-header">Add New Lending</div>

			<div class="container">
				<%
                user = (User) request.getAttribute("user");
            %>

				<h2>
					User:
					<%= user.getName() %></h2>

				<form action="saveLending" method="post"
					onsubmit="return validateLendingForm()">
					<input type="hidden" name="usr_id" value="<%= user.getId() %>" />

					<label for="borrower_name">Borrower Name:</label> <input
						type="text" name="borrower_name" id="borrower_name" required /> <label
						for="amount">Amount:</label> <input type="number" name="amount"
						id="amount" step="0.01" required />
					<div id="amountError"></div>

					<label for="returnDate">Expected Return Date:</label> <input
						type="date" name="expected_return_date" id="returnDate" required />
					<div id="dateError"></div>

					<label for="interest_to_be_received_monthly">Monthly
						Receiving Interest:</label> <input type="number"
						name="interest_to_be_received_monthly"
						id="interest_to_be_received_monthly" step="0.01" required />

					<button type="submit" class="btn-submit">Submit Lending</button>
				</form>
			</div>
		</div>
	</div>

	<script>
	
	function toggleSidebar() {
	    document.querySelector('.sidebar').classList.toggle('show');
	}
	
    function validateLendingForm() {
        let isValid = true;

        // Clear previous errors
        document.getElementById("amountError").innerText = "";
        document.getElementById("dateError").innerText = "";

        const amount = parseFloat(document.getElementById("amount").value);
        const returnDate = new Date(document.getElementById("returnDate").value);
        const today = new Date();
        today.setHours(0, 0, 0, 0); // Normalize to midnight

        // Amount must be > 0
        if (isNaN(amount) || amount <= 0) {
            document.getElementById("amountError").innerText = "Amount must be greater than 0.";
            isValid = false;
        }

        // Return date must be today or future
        if (returnDate < today) {
            document.getElementById("dateError").innerText = "Expected return date cannot be in the past.";
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>
