<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.pft.model.Category" %>
<%@ page import="com.pft.model.Expense" %>
<%@ page import="com.pft.model.ExpenseTransaction" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.time.LocalDate" %>
<%
    ExpenseTransaction transaction = (ExpenseTransaction) session.getAttribute("editTransaction");
%>
<html>
<head>
    <title>Edit Expense</title>
    <style>
/* Root variables for colors and dimensions */
		:root {
		    --primary-color: #3498db;
		    --secondary-color: #2ecc71;
		    --danger-color: #e74c3c;
		    --dark-color: #2c3e50;
		    --light-color: #ecf0f1;
		    --border-radius: 8px;
		}
		
		/* General reset and font settings */
		* {
		    box-sizing: border-box;
		    margin: 0;
		    padding: 0;
		}
		
		body {
		    font-family: Arial, Helvetica, sans-serif;
		    line-height: 1.6;
		    background-color: #f5f5f5;
		    color: #333;
		    display: flex;
		    justify-content: center;
		    align-items: center;
		    min-height: 80vh;
		}
		
		h2 {
		    color: var(--dark-color);
		    text-align: center;
		    margin-bottom: 30px;
		}
		
		/* Form container styling */
		#container {
		    width: 100%;
		    max-width: 60%; /* Adjust max-width for the form box */
		    margin: 20px;
		    padding: 20px;
		    background-color: white;
		    border-radius: var(--border-radius);
		    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
		}
		
		form {
		    display: flex;
		    flex-direction: column;
		}
		
		.form-group {
		    margin-bottom: 20px; /* Space between fields */
		}
		
		label {
		    display: block;
		    margin-bottom: 8px; /* Space between label and input */
		    font-weight: bold;
		    color: #333;
		}
		
		/* Styling for form elements */
		select, input[type="text"], input[type="date"] {
		    width: 100%;
		    padding: 12px; /* Increased padding for better space */
		    margin-top: 6px;
		    border: 1px solid #ccc;
		    border-radius: var(--border-radius);
		    font-size: 16px;
		}
		
		/* Focus styles for input fields */
		select:focus, input[type="text"]:focus, input[type="date"]:focus {
		    border-color: var(--primary-color);
		    outline: none;
		}
		
		/* Recurring fields visibility */
		#recurring-fields {
		    display: none; /* Hidden by default */
		}
		
		input[type="submit"] {
		    background-color: var(--primary-color);
		    color: white;
		    padding: 12px 25px;
		    border: none;
		    border-radius: var(--border-radius);
		    font-size: 18px;
		    cursor: pointer;
		    margin-top: 20px; /* Space before submit button */
		}
		
		input[type="submit"]:hover {
		    background-color: #2980b9;
		}
		
		/* Responsive adjustments */
		@media (max-width: 768px) {
		    #container {
		        width: 90%;
		    }
		
		    form {
		        padding: 15px;
		    }
		
		    input[type="submit"] {
		        font-size: 16px; /* Slightly smaller button text on small screens */
		        padding: 10px 20px;
		    }
		}

</style>
</head>
<body>

<div id="container">

<h2>Edit Expense</h2>
<form action="updateExpense" method="post" onsubmit="return validateForm()">
 
    <input type="hidden" name="id" value="<%=transaction.getId()%>"/>
 
        <div class="form-group">
        <label for="typeSelect">Type</label>
        <input name="type" type="text" id="type" value="<%= transaction.getType()%>" readonly/>
    </div>
 
	<%
	    Map<Integer, String> categories = (Map<Integer, String>) session.getAttribute("categoryMap");
	    Integer selectedCategoryId = transaction.getCategoryId();
	%>
	<div class="form-group">
	    <label for="category">Category</label>
	    <select name="categoryId" id="category">
	        <% if (categories != null) {
	               for (Map.Entry<Integer, String> entry : categories.entrySet()) {
	                   Integer id = entry.getKey();
	                   String name = entry.getValue();
	                   String selected = id.equals(selectedCategoryId) ? "selected" : "";
	        %>
	            <option value="<%= id %>" <%= selected %>><%= name %></option>
	        <% }
	           } %>
	    </select>
	</div>
 
    <div class="form-group">
        <label for="amount">Amount</label>
        <input type="text" name="amount" id="amount" value="<%= transaction.getAmount() %>" />
        <div id="amountError" style="color: red;"></div>
    </div>
 
    <div class="form-group">
        <label for="date">Date</label>
        <input type="date" name="date" id="date" value="<%= transaction.getDate() %>" />
        <div id="dateError" style="color: red;"></div>
    </div>
 
    <div class="form-group">
        <label for="description">Description</label>
        <input type="text" name="description" id="description" value="<%= transaction.getDescription() != null ? transaction.getDescription() : "" %>" />
    </div>
 
    <div id="recurring-fields" style="display: none;">
        <div class="form-group">
            <label for="frequency">Frequency</label>
            <select name="frequency" id="frequency">
                <option value="DAIL" <%= "DAIL".equals(transaction.getFrequency()) ? "selected" : "" %>>Daily</option>
                <option value="WKLY" <%= "WKLY".equals(transaction.getFrequency()) ? "selected" : "" %>>Weekly</option>
                <option value="MNTH" <%= "MNTH".equals(transaction.getFrequency()) ? "selected" : "" %>>Monthly</option>
            </select>
        </div>
    </div>
 
    <input type="submit" value="Update" />
</form>

<script>
    function validateForm() {
        let isValid = true;
        
        // Validate Amount (should be greater than 0)
        const amount = parseFloat(document.getElementById("amount").value);
        const amountError = document.getElementById("amountError");
        amountError.textContent = "";
        
        if (isNaN(amount) || amount <= 0) {
            amountError.textContent = "Amount must be greater than 0.";
            isValid = false;
        }
        
        // Validate Date (should not be in the future)
        const dateInput = document.getElementById("date");
        const dateError = document.getElementById("dateError");
        dateError.textContent = "";
        
        const today = new Date();
        const selectedDate = new Date(dateInput.value);

        // Set today's date to 00:00:00 for comparison (ignore time portion)
        
        if (selectedDate > today) {
            dateError.textContent = "Date should not be in the future.";
            isValid = false;
        }

        return isValid;
    }
</script>
</div>
</body>
<script>
    // Show recurring fields if needed
    const typeSelect = document.getElementById("typeSelect");
    const recurringFields = document.getElementById("recurring-fields");

    function toggleRecurringFields() {
        recurringFields.style.display = typeSelect.value === "Recurrent" ? "block" : "none";
    }

    typeSelect.addEventListener("change", toggleRecurringFields);
    window.onload = toggleRecurringFields;
</script>


</html>
