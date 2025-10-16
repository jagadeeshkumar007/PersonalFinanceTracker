<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="com.pft.model.SavingsContribution"%>
<%@ page import="java.util.List"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contributions for Goal</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
:root {
	--primary-color: #3498db;
	--secondary-color: #2ecc71;
	--dark-color: #2c3e50;
	--light-color: #ecf0f1;
	--danger-color: #e74c3c;
	--warning-color: #f39c12;
}
 
body {
	font-family: 'Arial', sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 0;
	color: #333;
	display: flex;
}
 
/* Main content container */
.main-content {
	flex: 1;
	margin-left: 250px; /* Same as sidebar width */
	transition: margin-left 0.3s;
}

/* Responsive sidebar adjustments */
@media (max-width: 768px) {
	.main-content {
		margin-left: 0;
		width: 100%;
	}
	
	.sidebar {
		transform: translateX(-100%);
		transition: transform 0.3s ease;
	}
	
	.sidebar.active {
		transform: translateX(0);
	}
	
	.menu-toggle {
		display: block;
	}
}

/* Menu toggle button for mobile */
.menu-toggle {
	display: none;
	position: fixed;
	top: 10px;
	left: 10px;
	z-index: 999;
	background-color: var(--primary-color);
	color: white;
	border: none;
	border-radius: 4px;
	padding: 8px 12px;
	cursor: pointer;
	box-shadow: 0 2px 5px rgba(0,0,0,0.2);
}

.container {
	width: 100%;
	max-width: 1200px;
	margin: auto;
	padding: 20px;
}
 
h1 {
	background-color: var(--dark-color);
	color: white;
	padding: 15px 20px;
	border-radius: 8px;
	text-align: center;
	margin-bottom: 25px;
	font-size: 1.8rem;
}
 
form {
	background-color: #fff;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	margin-bottom: 30px;
}
 
form div {
	margin-bottom: 15px;
}
 
form label {
	font-size: 0.95rem;
	display: block;
	margin-bottom: 5px;
	font-weight: 500;
}
 
form input[type="number"], form input[type="date"] {
	width: 100%;
	padding: 10px;
	font-size: 1rem;
	border-radius: 6px;
	border: 1px solid #ddd;
	background-color: #f9f9f9;
	box-sizing: border-box;
}
 
form button {
	padding: 10px 18px;
	background-color: var(--primary-color);
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 1rem;
	transition: background-color 0.2s;
}
 
form button:hover {
	background-color: #2980b9;
}
 
h2 {
	font-size: 1.3rem;
	margin-bottom: 15px;
	color: var(--dark-color);
}
 
table {
	width: 100%;
	border-collapse: collapse;
	background-color: #fff;
	border-radius: 8px;
	overflow: hidden;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	margin-bottom: 30px;
}
 
table thead {
	background-color: var(--primary-color);
	color: white;
}
 
table th, table td {
	padding: 12px 15px;
	text-align: left;
}
 
table tbody tr:nth-child(even) {
	background-color: #f9f9f9;
}
 
table tbody tr:hover {
	background-color: #ecf0f1;
}
 
td {
	font-size: 0.95rem;
}
 
.modal {
	display: none;
	position: fixed;
	z-index: 1100;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	overflow: auto;
	background-color: rgba(0, 0, 0, 0.4);
}
 
.modal-content {
	background-color: #fefefe;
	margin: 10% auto;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
	width: 90%;
	max-width: 500px;
}
 
.close {
	color: #aaa;
	float: right;
	font-size: 28px;
	font-weight: bold;
	cursor: pointer;
}
 
.close:hover, .close:focus {
	color: black;
	text-decoration: none;
}

button, .action-button {
	padding: 8px 16px;
	border: none;
	border-radius: 4px;
	font-size: 0.95rem;
	font-weight: 500;
	cursor: pointer;
	transition: background-color 0.2s, transform 0.1s;
}
 
button[type="submit"] {
	background-color: var(--primary-color);
	color: white;
}
 
button[type="submit"]:hover {
	background-color: #2980b9;
	transform: translateY(-2px);
}
 
button.edit-btn {
	background-color: var(--secondary-color);
	color: white;
	margin-right: 8px;
}
 
button.edit-btn:hover {
	background-color: #27ae60;
	transform: translateY(-2px);
}
 
a.delete-btn {
	background-color: var(--danger-color);
	color: white;
	padding: 8px 12px;
	text-decoration: none;
	border-radius: 4px;
	display: inline-block;
}
 
a.delete-btn:hover {
	background-color: #c0392b;
	transform: translateY(-2px);
}

div.goal-summary {
    background-color: var(--light-color);
    padding: 20px;
    border-left: 6px solid var(--primary-color);
    margin-bottom: 25px;
    border-radius: 8px;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
}

div.goal-summary p {
    margin: 8px 0;
    flex: 1 1 200px;
}

.error-message {
    color: var(--danger-color);
    font-size: 0.85rem;
    margin-top: 5px;
}

/* Media Queries for Responsive Design */
@media screen and (max-width: 768px) {
    .table-responsive {
        overflow-x: auto;
        width: 100%;
    }
    
    .action-buttons {
        display: flex;
        flex-direction: column;
        gap: 5px;
    }
    
    button.edit-btn {
        margin-right: 0;
        margin-bottom: 5px;
    }
    
    .modal-content {
        margin: 15% auto;
        width: 95%;
    }
    
    h1 {
        font-size: 1.5rem;
        padding: 12px 15px;
    }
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
	.container{
		padding: 1px 0px;
	}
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
                top: 15px;
                left: 15px;
                background-color: #3498db;
                color: #fff;
                border: none;
                border-radius: 5px;
                padding: 10px 15px;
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
</style>
</head>
<body>
    <!-- Include the sidebar -->
    <%@ include file="../sidebar.jsp" %>

    <!-- Mobile menu toggle button -->
    <button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>
    
    <div class="main-content">
        <div class="container">
            <h1><i class="fas fa-piggy-bank"></i> Contributions for Goal</h1>
    
            <!-- Form for adding new contribution -->
            <form action="addContribution" method="POST" onsubmit="return validateContributionForm()">
                <input type="hidden" name="svgId" value="${svgId}">
            
                <div>
                    <label for="amount"><i class="fas fa-inr"><strong>₹</strong></i> Contribution Amount</label>
                    <input type="number" name="amount" id="amount" required step="0.01" placeholder="Enter amount">
                    <div class="error-message amountError"></div>
                </div>
            
                <div>
                    <label for="date"><i class="fas fa-calendar-alt"></i> Contribution Date</label>
                    <input type="date" name="date" id="date" required>
                    <div class="error-message dateError"></div>
                </div>
            
                <button type="submit"><i class="fas fa-plus-circle"></i> Add Contribution</button>
            </form>
        
            <div class="goal-summary">
                <p><strong><i class="fas fa-bullseye"></i> Target Amount: </strong>₹${targetAmount}</p>
                <p><strong><i class="fas fa-check-circle"></i> Total Contributed: </strong>₹${totalContributed}</p>
                <p><strong><i class="fas fa-hourglass-half"></i> Remaining to Reach Goal: </strong>₹${remainingAmount}</p>
            </div>
        
            <h2><i class="fas fa-history"></i> Past Contributions</h2>
            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>Amount</th>
                            <th>Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        List<SavingsContribution> contributions = (List<SavingsContribution>) request.getAttribute("contributions");
                        if (contributions != null && !contributions.isEmpty()) {
                            for (SavingsContribution contribution : contributions) {
                        %>
                        <tr>
                            <td>₹<%=contribution.getAmount()%></td>
                            <td><%=contribution.getSvcDate()%></td>
                            <td class="action-buttons">
                                <!-- Edit Button -->
                                <button class="edit-btn"
                                    onclick="openEditModal(<%=contribution.getSvcId()%>, '<%=contribution.getAmount()%>', '<%=contribution.getSvcDate()%>', '<%=contribution.getSvgId()%>')">
                                    <i class="fas fa-edit"></i> Edit</button>
                                <!-- Delete Button -->
                                <a href="deleteContribution?svcId=<%=contribution.getSvcId()%>&svgId=<%=contribution.getSvgId()%>"
                                class="delete-btn">
                                    <i class="fas fa-trash-alt"></i> Delete
                                </a>
                            </td>
                        </tr>
                        <%
                        }
                        } else {
                        %>
                        <tr>
                            <td colspan="3">No contributions yet</td>
                        </tr>
                        <%
                        }
                        %>
                    </tbody>
                </table>
            </div>
        
            <!-- The Modal for Edit -->
            <div id="editModal" class="modal">
                <div class="modal-content">
                    <span class="close" onclick="closeEditModal()">&times;</span>
                    <h2><i class="fas fa-edit"></i> Edit Contribution</h2>
                    <form id="editContributionForm" action="updateContribution" method="POST" onsubmit="return validateEditContributionForm()">
                        <input type="hidden" name="svcId" id="editSvcId">
                        <input type="hidden" name="svgId" id="editSvgId">
                    
                        <div>
                            <label for="editAmount"><i class="fas fa-dollar-sign"></i> Contribution Amount</label>
                            <input type="number" name="amount" id="editAmount" required step="0.01">
                            <div class="error-message editAmountError"></div>
                        </div>
                    
                        <div>
                            <label for="editDate"><i class="fas fa-calendar-alt"></i> Contribution Date</label>
                            <input type="date" name="date" id="editDate" required>
                            <div class="error-message editDateError"></div>
                        </div>
                    
                        <button type="submit"><i class="fas fa-save"></i> Update Contribution</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <script>
    function toggleSidebar() {
        document.querySelector('.sidebar').classList.toggle('show');
    }
    
        // Function to open the modal with pre-filled data
        function openEditModal(svcId, amount, date, svgId) {
            document.getElementById("editSvcId").value = svcId;
            document.getElementById("editAmount").value = amount;
            document.getElementById("editDate").value = date;
            document.getElementById("editSvgId").value = svgId;
            document.getElementById("editModal").style.display = "block";
        }
        
        // Function to close the modal
        function closeEditModal() {
            document.getElementById("editModal").style.display = "none";
        }
        
        // Close the modal if the user clicks anywhere outside of it
        window.onclick = function(event) {
            if (event.target == document.getElementById("editModal")) {
                closeEditModal();
            }
        }
        
        function validateContributionForm() {
            let isValid = true;
            
            // Clear previous error messages
            let errorMessages = document.querySelectorAll('.error-message');
            errorMessages.forEach(error => error.innerText = "");
            
            // Validate Contribution Amount (should not be 0 or less)
            const amount = parseFloat(document.getElementById("amount").value);
            const amountError = document.querySelector(".amountError");
            
            if (isNaN(amount) || amount <= 0) {
                amountError.innerText = "Contribution amount must be greater than 0.";
                isValid = false;
            }
            
            // Validate Contribution Date (should not be a future date)
            const contributionDate = new Date(document.getElementById("date").value);
            const today = new Date();
           
            
            return isValid;
        }
        
        function validateEditContributionForm() {
            let isValid = true;
            
            // Clear only the edit form's error messages
            document.querySelector(".editAmountError").innerText = "";
            document.querySelector(".editDateError").innerText = "";
            
            // Validate amount
            const amount = parseFloat(document.getElementById("editAmount").value);
            if (isNaN(amount) || amount <= 0) {
                document.querySelector(".editAmountError").innerText = "Contribution amount must be greater than 0.";
                isValid = false;
            }
            
            // Validate date
            const contributionDate = new Date(document.getElementById("editDate").value);
            const today = new Date();
            today.setHours(0, 0, 0, 0);
            
           
            
            return isValid;
        }
        
        // Mobile menu toggle
        // Hide sidebar on wider screens if it was hidden on mobile
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                document.querySelector('.sidebar').classList.remove('active');
            }
        });
    </script>
</body>
</html>