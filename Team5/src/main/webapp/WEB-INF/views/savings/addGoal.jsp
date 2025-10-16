<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="com.pft.model.SavingsGoal, com.pft.model.BankAccount"%>
<%@ page import="java.util.*"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Savings Goals Dashboard</title>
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
 
.main-content {
    margin-left: 250px;
    width: calc(100% - 250px);
    padding: 20px;
    transition: margin-left 0.3s ease;
}
 
.container {
    width: 100%;
    max-width: 1200px;
    margin: auto;
    padding: 20px;
}
 
.page-header {
    background-color: var(--dark-color);
    color: white;
    padding: 20px;
    margin-bottom: 30px;
    border-radius: 10px;
    text-align: center;
}
 
.card-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    justify-content: flex-start;
    margin-bottom: 30px;
}
 
.card {
    background-color: #fff;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
    padding: 20px;
    width: calc(33.33% - 20px);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
 
.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
}
 
.card-title {
    font-size: 1.3rem;
    color: var(--dark-color);
    margin-bottom: 12px;
    font-weight: 600;
}
 
.card-value {
    font-size: 1rem;
    margin-bottom: 8px;
}
 
.card-footer {
    display: flex;
    gap: 8px;
    margin-top: 15px;
    flex-wrap: wrap;
}
 
.btn {
    padding: 8px 12px;
    background-color: var(--primary-color);
    color: white;
    border-radius: 6px;
    text-decoration: none;
    border: none;
    cursor: pointer;
    font-size: 0.9rem;
}
 
.btn:hover {
    background-color: #2980b9;
}
 
form {
    background-color: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
    margin-bottom: 30px;
}
 
form h2 {
    margin-top: 0;
    color: var(--dark-color);
}
 
form div {
    margin-bottom: 15px;
}
 
form label {
    font-size: 1rem;
    display: block;
    margin-bottom: 5px;
    color: var(--dark-color);
}
 
form input, form select, form textarea {
    width: 100%;
    padding: 10px;
    font-size: 1rem;
    border-radius: 6px;
    border: 1px solid #ccc;
    background-color: #f9f9f9;
    box-sizing: border-box;
}
 
form textarea {
    min-height: 80px;
    resize: vertical;
}
 
form button {
    padding: 10px 16px;
    background-color: var(--primary-color);
    color: white;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 1rem;
}
 
form button:hover {
    background-color: #2980b9;
}
 
/* Modal styles */
#editModal {
    display: none;
    position: fixed;
    z-index: 10000;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.5);
    justify-content: center;
    align-items: center;
}
 
#editModal .modal-content {
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    width: 90%;
    max-width: 500px;
    position: relative;
}
 
#editModal h2 {
    margin-top: 0;
    color: var(--dark-color);
}
 
.error-message {
    color: var(--danger-color);
    font-size: 0.9rem;
    margin-top: 5px;
}
 
.alert {
    background-color: var(--warning-color);
    color: white;
    padding: 10px 15px;
    border-radius: 8px;
    margin-top: 15px;
    font-weight: bold;
    animation: blink 1s infinite;
}
 
@keyframes blink {
    0%, 100% { opacity: 1; }
    50% { opacity: 0.6; }
}

/* Mobile menu toggle */
.menu-toggle {
    display: none;
    position: fixed;
    top: 15px;
    left: 15px;
    z-index: 1000;
    background-color: var(--primary-color);
    color: white;
    border: none;
    border-radius: 5px;
    padding: 8px;
    cursor: pointer;
}

/* Responsive styles */
@media (max-width: 1024px) {
    .card {
        width: calc(50% - 20px);
    }
}
 
@media (max-width: 768px) {
    .menu-toggle {
        display: block;
    }
    
    .sidebar {
        transform: translateX(-100%);
        transition: transform 0.3s ease;
    }
    
    .sidebar.active {
        transform: translateX(0);
    }
    
    .main-content {
        margin-left: 0;
        width: 100%;
    }
    
    .card {
        width: 100%;
    }
    
    .card-footer {
        flex-direction: column;
    }
    
    .card-footer .btn {
        width: 80%;
        text-align: center;
    }
}

@media (max-width: 480px) {
    .container {
        padding: 10px;
    }
    
    .page-header {
        padding: 15px;
    }
    
    .page-header h1 {
        font-size: 1.5rem;
    }
    
    form, .card {
        padding: 15px;
    }
}
</style>
</head>
<body>
    <button class="menu-toggle" id="menuToggle">
        <i class="fas fa-bars"></i>
    </button>

    <!-- Include the sidebar -->
    <% String activePage = "savings"; %>
    <%@ include file="../sidebar.jsp" %>
    
    <div class="main-content">
        <div class="container">
            <div class="page-header">
                <h1>Savings Goals Dashboard</h1>
            </div>
 
            <!-- Goals List -->
            <div class="card-container">
                <%
                List<SavingsGoal> goals = (List<SavingsGoal>) request.getAttribute("goals");
                List<BankAccount> bankAccounts = (List<BankAccount>) request.getAttribute("bankAccounts");
                if (goals != null && !goals.isEmpty()) {
                    for (SavingsGoal goal : goals) {
                %>
                <div class="card">
                    <div class="card-title"><%=goal.getSvgName()%></div>
                    <div class="card-value">
                        Target: ₹<%=goal.getSvgTargetAmount()%></div>
                    <div class="card-value">
                        Deadline:
                        <%=goal.getSvgDeadline()%></div>
                    <div class="card-value">
                        Description:
                        <%=goal.getSvgDesc()%></div>
                    <div class="card-value">
                        Savings Bank Name:
                        <%=goal.getSvgAccName()%></div>
     
                    <%
                    Map<Integer, String> alerts = (Map<Integer, String>) request.getAttribute("alerts");
                    String alertMessage = alerts != null ? alerts.get(goal.getSvgId()) : null;
                    if (alertMessage != null) {
                    %>
                    <div class="alert"><%=alertMessage%></div>
                    <%
                    }
                    %>
                    <div class="card-footer">
                        <button class="btn"
                            onclick="openEditModal('<%=goal.getSvgId()%>', '<%=goal.getSvgName()%>', '<%=goal.getSvgTargetAmount()%>', '<%=goal.getSvgDeadline()%>', '<%=goal.getSvgDesc().replace("'", "\\\\'")%>', '<%=goal.getSvgAccId()%>')">Edit</button>
                        <a href="deleteGoal?svgId=<%=goal.getSvgId()%>" class="btn"
                            style="background-color: var(--danger-color);">Delete</a> 
                        <a href="contributions?svgId=<%=goal.getSvgId()%>" class="btn"
                            style="background-color: var(--secondary-color);">Contributions</a>
                    </div>
                </div>
                <%
                }
                }
                %>
            </div>
 
            <!-- Add Goal Form -->
            <form action="createGoal" method="POST"
                onsubmit="return validateGoalForm()">
                <h2>Add New Goal</h2>
     
                <div>
                    <label for="goalName">Goal Name</label> 
                    <input type="text" name="goalName" id="goalName" required>
                </div>
     
                <div>
                    <label for="targetAmount">Target Amount</label> 
                    <input type="number" name="targetAmount" id="targetAmount" required>
                    <div id="targetAmountError" class="error-message"></div>
                </div>
     
                <div>
                    <label for="deadline">Deadline</label> 
                    <input type="date" name="deadline" id="deadline" required>
                    <div id="deadlineError" class="error-message"></div>
                </div>
     
                <div>
                    <label for="description">Description</label>
                    <textarea name="description" id="description" ></textarea>
                </div>
     
                <div>
                    <label for="svgAccName">Bank Account</label> 
                    <select name="svgAccName" id="svgAccName" required>
                        <%
                        for (BankAccount acc : bankAccounts) {
                        %>
                        <option value="<%=acc.getAccId()%>"><%=acc.getAccName()%></option>
                        <%
                        }
                        %>
                    </select>
                </div>
     
                <button type="submit">Add Goal</button>
            </form>
        </div>
    </div>
 
    <!-- Edit Modal -->
    <div id="editModal">
        <div class="modal-content">
            <h2>Edit Goal</h2>
            <form id="editForm" action="editGoal" method="POST"
                onsubmit="return validateEditGoalForm()">
                <input type="hidden" name="svgId" id="editSvgId">
 
                <div>
                    <label for="editGoalName">Goal Name</label> 
                    <input type="text" name="goalName" id="editGoalName" required>
                </div>
 
                <div>
                    <label for="editTargetAmount">Target Amount</label> 
                    <input type="number" name="targetAmount" id="editTargetAmount" required>
                    <div class="error-message targetAmountError"></div>
                </div>
 
                <div>
                    <label for="editDeadline">Deadline</label> 
                    <input type="date" name="deadline" id="editDeadline" required>
                    <div class="error-message deadlineError"></div>
                </div>
 
                <div>
                    <label for="editDescription">Description</label>
                    <textarea name="description" id="editDescription" required></textarea>
                </div>
 
                <div>
                    <label for="editAccName">Bank Account</label> 
                    <select name="svgAccName" id="editAccName" required>
                        <%
                        for (BankAccount acc : bankAccounts) {
                        %>
                        <option value="<%=acc.getAccId()%>"><%=acc.getAccName()%></option>
                        <%
                        }
                        %>
                    </select>
                </div>
 
                <button type="submit">Save Changes</button>
                <button type="button" onclick="closeEditModal()"
                    style="background-color: var(--danger-color); margin-left: 10px;">Cancel</button>
            </form>
        </div>
    </div>
 
    <!-- Scripts -->
    <script>
        // Form Validation Scripts
        function validateGoalForm() {
            let isValid = true;
     
            // Clear previous error messages
            document.getElementById("targetAmountError").innerText = "";
            document.getElementById("deadlineError").innerText = "";
     
            // Validate Target Amount (should be greater than 0)
            const targetAmount = parseFloat(document.getElementById("targetAmount").value);
            if (isNaN(targetAmount) || targetAmount <= 0) {
                document.getElementById("targetAmountError").innerText = "Target amount must be greater than 0.";
                isValid = false;
            }
     
            // Validate Deadline (should not be in the past)
            const deadline = new Date(document.getElementById("deadline").value);
            const today = new Date();
            today.setHours(0, 0, 0, 0); // Reset time to compare just the date
            
            if (deadline < today) {
                document.getElementById("deadlineError").innerText = "Deadline cannot be in the past.";
                isValid = false;
            }
     
            return isValid;
        }
        
        function validateEditGoalForm() {
            let isValid = true;
     
            // Clear previous error messages
            let errorMessages = document.querySelectorAll('.error-message');
            errorMessages.forEach(error => error.innerText = "");
     
            // Validate Target Amount (should be greater than 0)
            const targetAmount = parseFloat(document.getElementById("editTargetAmount").value);
            const targetAmountError = document.querySelector(".targetAmountError");
     
            if (isNaN(targetAmount) || targetAmount <= 0) {
                targetAmountError.innerText = "Target amount must be greater than 0.";
                isValid = false;
            }
     
            // Validate Deadline (should not be in the past)
            const deadline = new Date(document.getElementById("editDeadline").value);
            const today = new Date();
            today.setHours(0, 0, 0, 0); // Reset time to compare just the date
            
            const deadlineError = document.querySelector(".deadlineError");
     
            if (deadline < today) {
                deadlineError.innerText = "Deadline cannot be in the past.";
                isValid = false;
            }
     
            return isValid;
        }
    
        // Modal Functions
        function openEditModal(svgId, goalName, targetAmount, deadline, description, accId) {
            document.getElementById('editSvgId').value = svgId;
            document.getElementById('editGoalName').value = goalName;
            document.getElementById('editTargetAmount').value = targetAmount;
            document.getElementById('editDeadline').value = deadline;
            document.getElementById('editDescription').value = description;
            
            const accDropdown = document.getElementById('editAccName');
            for (let i = 0; i < accDropdown.options.length; i++) {
                if (accDropdown.options[i].value == accId) {
                    accDropdown.selectedIndex = i;
                    break;
                }
            }
     
            document.getElementById('editModal').style.display = 'flex';
        }
     
        function closeEditModal() {
            document.getElementById('editModal').style.display = 'none';
        }
        
        // Toggle sidebar for mobile view
        document.getElementById('menuToggle').addEventListener('click', function() {
            document.querySelector('.sidebar').classList.toggle('active');
        });
    </script>
</body>
</html>