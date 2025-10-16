<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="com.pft.model.BankAccount" %>
<%@ page import="java.util.List" %>
 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Accounts | Personal Finance Tracker</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
            --danger-color: #e74c3c;
        }
 
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
            color: #333;
        }
 
        .main-content {
            margin-left: 250px;
            padding: 30px;
            transition: margin-left 0.3s;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-header h1 {
            margin: 0;
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
 
        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 30px;
        }
 
        .card {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
            padding: 20px;
            flex: 1 1 300px;
            min-width: 300px;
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
            font-size: 1.1rem;
            margin-bottom: 8px;
        }
        
        .balance-value {
            font-size: 1.4rem;
            font-weight: bold;
            color: var(--primary-color);
            margin: 15px 0;
        }
 
        .card-footer {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
 
        .btn {
            padding: 10px 16px;
            background-color: var(--primary-color);
            color: white;
            border-radius: 6px;
            text-decoration: none;
            border: none;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.2s;
        }
 
        .btn:hover {
            background-color: #2980b9;
        }
 
        .btn-danger {
            background-color: var(--danger-color);
        }
 
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        .btn-secondary {
            background-color: var(--secondary-color);
        }
        
        .btn-secondary:hover {
            background-color: #27ae60;
        }
 
        .form-container {
            background-color: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }
        
        .form-container h2 {
            color: var(--dark-color);
            margin-top: 0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--light-color);
        }
 
        .form-group {
            margin-bottom: 15px;
        }
 
        .form-group label {
            font-size: 1rem;
            display: block;
            margin-bottom: 5px;
            color: var(--dark-color);
        }
 
        .form-control {
            width: 100%;
            padding: 10px;
            font-size: 1rem;
            border-radius: 6px;
            border: 1px solid #ddd;
            background-color: #f9f9f9;
            box-sizing: border-box;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
 
        .modal {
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
 
        .modal-content {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            width: 500px;
            max-width: 90%;
            position: relative;
        }
        
        .summary-stats {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            flex: 1;
            background-color: #fff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            text-align: center;
        }
        
        .stat-card h3 {
            margin-top: 0;
            color: var(--dark-color);
            font-size: 1rem;
        }
        
        .stat-value {
            font-size: 1.8rem;
            font-weight: bold;
            color: var(--primary-color);
        }
        
        .hamburger-menu {
            display: none;
            font-size: 24px;
            cursor: pointer;
            position: fixed;
            top: 15px;
            left: 15px;
            z-index: 1000;
            color: var(--primary-color);
            background-color: white;
            border-radius: 5px;
            width: 40px;
            height: 40px;
            justify-content: center;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
 
        /* Responsive styles */
        @media (max-width: 992px) {
            .main-content {
                margin-left: 0;
            }
            
            .hamburger-menu {
                display: flex;
            }
            
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
            }
            
            .sidebar.active {
                transform: translateX(0);
            }
            
            .summary-stats {
                flex-direction: column;
                gap: 10px;
            }
        }
        
        @media (max-width: 768px) {
            .card-container {
                flex-direction: column;
            }
            
            .card {
                min-width: auto;
            }
            
            .page-header {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }
            
            .action-buttons {
                justify-content: space-between;
            }
        }
        
        @media (max-width: 576px) {
            .container {
                padding: 10px;
            }
            
            .card-footer {
                flex-direction: column;
            }
            
            .card-footer .btn {
                width: 80%;
                text-align: center;
            }
        }
    </style>
</head>
<body>
<!-- Include the sidebar -->
<%@ include file="../sidebar.jsp" %>

<div class="hamburger-menu">
    <i class="fas fa-bars"></i>
</div>

<div class="main-content">
    <div class="container">
        <div class="page-header">
            <h1><i class="fas fa-university"></i> Bank Accounts</h1>
            <div class="action-buttons">
                <a href="transfer" class="btn btn-secondary"><i class="fas fa-exchange-alt"></i> Transfer Funds</a>
            </div>
        </div>
        
        <div class="summary-stats">
            <div class="stat-card">
                <h3>Total Accounts</h3>
                <%
                    int totalAccounts = 0;
                    double totalBalance = 0.0;
                    List<BankAccount> accounts = (List<BankAccount>) request.getAttribute("accounts");
                    if (accounts != null) {
                        totalAccounts = accounts.size();
                        
                        for (BankAccount acc : accounts) {
                            totalBalance += acc.getAccBalance();
                        }
                    }
                %>
                <div class="stat-value"><%= totalAccounts %></div>
            </div>
            <div class="stat-card">
                <h3>Total Balance</h3>
                <div class="stat-value">₹ <%= String.format("%.2f", totalBalance) %></div>
            </div>
        </div>
        
        <div class="card-container">
            <%
                if (accounts != null) {
                    for (BankAccount acc : accounts) {
            %>
            <div class="card">
                <div class="card-title"><%= acc.getAccName() %></div>
                <div class="card-value">Type: <%= acc.getAccType() %></div>
                <div class="balance-value">₹ <%= String.format("%.2f", acc.getAccBalance()) %></div>
                <div class="card-footer">
                    <button class="btn" onclick="openEditModal('<%= acc.getAccName() %>', '<%= acc.getAccType() %>', '<%= acc.getAccBalance() %>')"><i class="fas fa-edit"></i> Edit</button>
                    <a href="deleteAccount?accId=<%= acc.getAccId() %>" class="btn btn-danger"><i class="fas fa-trash"></i> Delete</a>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>
    
        <div class="form-container">
            <h2>Add New Account</h2>
            <form action="addAccount" method="post">
                <div class="form-group">
                    <label for="accName">Account Name:</label>
                    <input type="text" id="accName" name="accName" class="form-control" required>
                </div>
                <div class="form-group">
                    <label for="accType">Account Type:</label>
                    <input type="text" id="accType" name="accType" class="form-control" required>
                </div>
                <div class="form-group">
                    <label for="accBalance">Initial Balance:</label>
                    <input type="number" id="accBalance" step="0.01" name="accBalance" class="form-control" required>
                </div>
                <button type="submit" class="btn"><i class="fas fa-plus"></i> Add Account</button>
            </form>
        </div>
    </div>
</div>

<!-- Edit Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <h2>Edit Account</h2>
        <form action="updateAccount" method="post">
            <div class="form-group">
                <label for="editName">Account Name:</label>
                <input type="text" id="editName" name="accName" class="form-control" readonly>
            </div>
            <div class="form-group">
                <label for="editType">Account Type:</label>
                <input type="text" id="editType" name="accType" class="form-control" readonly>
            </div>
            <div class="form-group">
                <label for="editBalance">Balance:</label>
                <input type="number" step="0.01" id="editBalance" name="accBalance" class="form-control" required>
            </div>
            <div class="form-group" style="display: flex; gap: 10px;">
                <button type="submit" class="btn"><i class="fas fa-save"></i> Save Changes</button>
                <button type="button" onclick="closeEditModal()" class="btn btn-danger"><i class="fas fa-times"></i> Cancel</button>
            </div>
        </form>
    </div>
</div>

<!-- Scripts -->
<script>
    // Modal functions
    function openEditModal(name, type, balance) {
        document.getElementById('editName').value = name;
        document.getElementById('editType').value = type;
        document.getElementById('editBalance').value = balance;
        document.getElementById('editModal').style.display = 'flex';
    }
    
    function closeEditModal() {
        document.getElementById('editModal').style.display = 'none';
    }
    
    // Responsive sidebar toggle
    const hamburgerMenu = document.querySelector('.hamburger-menu');
    const sidebar = document.querySelector('.sidebar');
    
    hamburgerMenu.addEventListener('click', function() {
        sidebar.classList.toggle('active');
    });
    
    // Close sidebar when clicking outside on mobile
    document.addEventListener('click', function(event) {
        const isClickInsideSidebar = sidebar.contains(event.target);
        const isClickInsideHamburger = hamburgerMenu.contains(event.target);
        
        if (!isClickInsideSidebar && !isClickInsideHamburger && window.innerWidth <= 992) {
            sidebar.classList.remove('active');
        }
    });
    
    // Close modal when clicking outside
    window.addEventListener('click', function(event) {
        const modal = document.getElementById('editModal');
        if (event.target === modal) {
            closeEditModal();
        }
    });
</script>
</body>
</html>