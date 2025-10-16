<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Personal Finance Tracker</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Chart.js for graphs -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.7.0/chart.min.js"></script>
    <!-- Bootstrap JS and Popper.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/2.11.6/umd/popper.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.min.js"></script>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f7fa;
            color: #2c3e50;
        }
        
        .main-content {
            margin-left: 250px; /* Same as sidebar width */
            padding: 20px;
            transition: margin-left 0.3s;
        }
        
        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
            }
        }
        
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }
        
        .dashboard-title h1 {
            font-size: 1.8rem;
            color: #2c3e50;
        }
        
        .date-info {
            color: #7f8c8d;
            font-size: 0.9rem;
        }
        
        .dashboard-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .dashboard-actions button {
            padding: 8px 15px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .dashboard-actions button:hover {
            background-color: #2980b9;
        }
        
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }
        
        .card {
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .card-header h3 {
            font-size: 1.1rem;
            color: #2c3e50;
        }
        
        .card-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        
        .transaction-categoryincome-bg {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
            
            background-color: #2ecc71;
        }
        
        .transaction-categoryexpense-bg {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
			background-color: #e74c3c;        
		}
        
        
        .income-bg {
            background-color: #2ecc71;
        }
        
        .expense-bg {
            background-color: #e74c3c;
        }
        
        .savings-bg {
            background-color: #3498db;
        }
        
        .budget-bg {
            background-color: #9b59b6;
        }
        
        .transaction-bg {
            background-color: #f39c12;
        }
        
        .asset-bg {
            background-color: #1abc9c;
        }
        
        .card-value {
            font-size: 1.8rem;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .card-change {
            font-size: 0.85rem;
            display: flex;
            align-items: center;
        }
        
        .positive-change {
            color: #2ecc71;
        }
        
        .negative-change {
            color: #e74c3c;
        }
        
        .chart-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }
        
        @media (max-width: 992px) {
            .chart-grid {
                grid-template-columns: 1fr;
            }
        }
        
        .chart-container {
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .chart-title {
            margin-bottom: 15px;
            font-size: 1.1rem;
            color: #2c3e50;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .chart-title .refresh-btn {
            background: none;
            border: none;
            color: #3498db;
            cursor: pointer;
            font-size: 0.9rem;
        }
        
        .transaction-history {
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .transaction-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #ecf0f1;
        }
        
        .transaction-item:last-child {
            border-bottom: none;
        }
        
        .transaction-info {
            display: flex;
            align-items: center;
        }
        
        .transaction-category {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
        }
        
        .transaction-details h4 {
            font-size: 1rem;
            margin-bottom: 3px;
        }
        
        .transaction-date {
            font-size: 0.8rem;
            color: #7f8c8d;
        }
        
        .transaction-amount {
            font-weight: bold;
        }
        .transaction-amountincome-amount {
            font-weight: bold;
             color: #2ecc71;
        }
        .transaction-amountexpense-amount {
            color: #e74c3c;
            font-weight: bold;
        }
        
        .income-amount {
            color: #2ecc71;
        }
        
        .expense-amount {
            color: #e74c3c;
        }
        
        .budget-progress {
            display: flex;
            flex-direction: column;
            margin-top: 20px;
        }
        
        .budget-category {
            margin-bottom: 15px;
        }
        
        .budget-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
        }
        
        .budget-bar {
            height: 8px;
            background-color: #ecf0f1;
            border-radius: 4px;
            overflow: hidden;
        }
        
        .budget-progress-bar {
            height: 100%;
            border-radius: 4px;
        }
        
        .budget-safe {
            background-color: #2ecc71;
        }
        
        .budget-warning {
            background-color: #f39c12;
        }
        
        .budget-danger {
            background-color: #e74c3c;
        }
        
        .view-all {
            text-align: center;
            margin-top: 15px;
        }
        
        .view-all a {
            color: #3498db;
            text-decoration: none;
        }
        
        #expenseCategoryChart {
            height: 250px !important;
        }
        
        #incomeExpenseChart {
            height: 250px !important;
        }
        
        .filters-container {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        .spinner-border {
            width: 1rem;
            height: 1rem;
            margin-right: 5px;
            display: none;
        }
        
        /* Notification styles */
        .notification-btn {
            position: relative;
            background: none;
            border: none;
            font-size: 1.5rem;
            color: #3498db;
            cursor: pointer;
        }
        
        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background-color: #e74c3c;
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            font-size: 0.7rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .notification-panel {
            width: 350px;
            max-height: 400px;
            overflow-y: auto;
        }
        
        .notification-item {
            padding: 10px;
            border-bottom: 1px solid #ecf0f1;
        }
        
        .notification-item:last-child {
            border-bottom: none;
        }
        
        .notification-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
        }
        
        .notification-title {
            font-weight: bold;
        }
        
        .notification-time {
            font-size: 0.8rem;
            color: #7f8c8d;
        }
        
        .notification-content {
            font-size: 0.9rem;
        }
        
        .notification-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 5px;
        }
        
        .notification-btn-action {
            font-size: 0.8rem;
            color: #3498db;
            cursor: pointer;
        }
        
        .unread {
            background-color: #ebf5fb;
        }
        
        .error-message {
            color: #e74c3c;
            background-color: #fadbd8;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 10px;
            display: none;
        }
        
        .loading-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 200px;
        }
        
        .skeleton-loader {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
            border-radius: 4px;
            height: 20px;
            margin-bottom: 10px;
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
	
	
    <jsp:include page="sidebar.jsp" />
    <button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>
    <div class="main-content">
        <div class="dashboard-header">
            <div class="dashboard-title">
                <h1>Dashboard</h1>
                <p class="date-info" id="currentDate"></p>
            </div>
            <div class="dashboard-actions">
                <!-- Notification Button -->
                <button type="button" class="notification-btn" id="notificationBtn" data-bs-toggle="dropdown" aria-expanded="false">
                    <i class="fas fa-bell"></i>
                    <span class="notification-badge"></span>
                </button>
                <div class="dropdown-menu dropdown-menu-end p-0 notification-panel" aria-labelledby="notificationBtn">
                    <div class="p-2 border-bottom">
                        <h6 class="mb-0">Notifications</h6>
                    </div>
                    <div id="notificationList">
                        <!-- Notifications will be loaded here -->
                    </div>
                    <!-- <div class="p-2 border-top text-center">
                        <a href="#" class="text-decoration-none">View All</a>
                    </div> -->
                </div>
            </div>
        </div>
        
        <!-- Date Filters -->
        <div class="filters-container">
            <div class="input-group" style="max-width: 170px;">
                <span class="input-group-text">From</span>
                <input type="date" id="fromDate" class="form-control">
            </div>
            <div class="input-group" style="max-width: 170px;">
                <span class="input-group-text">To</span>
                <input type="date" id="toDate" class="form-control">
            </div>
            <button id="applyFilters" class="btn btn-primary">
                <span class="spinner-border spinner-border-sm" id="filterSpinner"></span>
                Apply Filters
            </button>
            <button id="resetFilters" class="btn btn-outline-secondary">Reset</button>
        </div>
        
        <!-- Error Message Container -->
        <div class="error-message" id="errorMessage"></div>
        
        <!-- Summary Cards Section -->
        <div class="summary-cards" id="summaryCards">
            <!-- Cards will be loaded via JS -->
        </div>
        
        <!-- Chart Section -->
        <div class="chart-grid">
            <!-- Income vs Expense Chart -->
            <div class="chart-container">
                <h3 class="chart-title">
                    Income vs Expenses
                    <button class="refresh-btn" id="refreshIncomeExpenseChart">
                        <i class="fas fa-sync-alt"></i>
                    </button>
                </h3>
                <canvas id="incomeExpenseChart"></canvas>
            </div>
            
            <!-- Expense Distribution Chart -->
            <div class="chart-container">
                <h3 class="chart-title">
                    Expense Categories
                    <button class="refresh-btn" id="refreshExpenseCategoryChart">
                        <i class="fas fa-sync-alt"></i>
                    </button>
                </h3>
                <canvas id="expenseCategoryChart"></canvas>
            </div>
        </div>
        
        <!-- Lower Section Grid -->
        <div class="chart-grid">
            <!-- Recent Transactions Section -->
            <div class="transaction-history">
                <h3 class="chart-title">
                    Recent Transactions
                    <button class="refresh-btn" id="refreshTransactions">
                        <i class="fas fa-sync-alt"></i>
                    </button>
                </h3>
                <div id="transactionsContainer">
                    <!-- Transactions will be loaded via JS -->
                </div>
                <div class="view-all">
                    <a href="${pageContext.request.contextPath}/transaction/transactions">View All Transactions <i class="fas fa-chevron-right"></i></a>
                </div>
            </div>
            
            <!-- Budget Progress -->
            <div class="chart-container">
                <h3 class="chart-title">
                    Budget Progress
                    <button class="refresh-btn" id="refreshBudgets">
                        <i class="fas fa-sync-alt"></i>
                    </button>
                </h3>
                <div id="budgetContainer">
                    <!-- Budgets will be loaded via JS -->
                </div>
                <div class="view-all">
                    <a href="${pageContext.request.contextPath}/budgets">View Full Budget <i class="fas fa-chevron-right"></i></a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
    function toggleSidebar() {
        document.querySelector('.sidebar').classList.toggle('show');
    }
    
        // Initialize date today
        document.addEventListener('DOMContentLoaded', function() {
            const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
            document.getElementById('currentDate').textContent = new Date().toLocaleDateString('en-US', options);
            
            // Set default date values (current month)
            const today = new Date();
            const firstDay = new Date(today.getFullYear(), today.getMonth(), 1);
            
            const fromDateInput = document.getElementById('fromDate');
            const toDateInput = document.getElementById('toDate');
            
            fromDateInput.valueAsDate = firstDay;
            toDateInput.valueAsDate = today;
            
            // Load initial data
            loadAllData();
            
            // Load notifications
            loadNotifications();
        });
        
        function formatDateForDisplay(dateString) {
            const date = new Date(dateString);
            const day = String(date.getDate()).padStart(2, '0');
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const year = date.getFullYear();
            return `\${day}/\${month}/\${year}`;
        }
        
        // Format currency
        function formatCurrency(value) {
            return "₹" + parseFloat(value).toLocaleString('en-IN');
        }
        
        // Error handling
        function showError(message) {
            const errorElement = document.getElementById('errorMessage');
            errorElement.textContent = message;
            errorElement.style.display = 'block';
            
            // Hide after 5 seconds
            setTimeout(() => {
                errorElement.style.display = 'none';
            }, 5000);
        }
        
        // Show loading state
        function setLoading(elementId, isLoading) {
            const element = document.getElementById(elementId);
            if (isLoading) {
                element.innerHTML = `
                    <div class="loading-container">
                        <div class="spinner-border text-primary" role="status" style="display: block;">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                    </div>
                `;
            }
        }
        
        // Create skeleton loaders
        function createSkeletonLoaders(containerId, count) {
            const container = document.getElementById(containerId);
            let skeletonHTML = '';
            
            for (let i = 0; i < count; i++) {
                skeletonHTML += '<div class="skeleton-loader" style='+`width: \${Math.floor(Math.random() * 30) + 70}%`+';></div>';
            }
            
            container.innerHTML = skeletonHTML;
        }
        
        // Get filter dates
        function getFilterDates() {
            const fromDate = document.getElementById('fromDate').value;
            const toDate = document.getElementById('toDate').value;
            
            if (!fromDate || !toDate) {
                showError('Please select both from and to dates');
                return null;
            }
            
            return { fromDate, toDate };
        }
        
        // Load all data
        function loadAllData() {
            const dates = getFilterDates();
            if (!dates) return;
            
            loadSummaryCards(dates);
            loadIncomeExpenseChart();
            loadExpenseCategoryChart(dates);
            loadRecentTransactions();
            loadBudgetProgress();
        }
        
        // Event listeners for filters
        document.getElementById('applyFilters').addEventListener('click', function() {
            document.getElementById('filterSpinner').style.display = 'inline-block';
            loadAllData();
            setTimeout(() => {
                document.getElementById('filterSpinner').style.display = 'none';
            }, 1000);
        });
        
        document.getElementById('resetFilters').addEventListener('click', function() {
            const today = new Date();
            const firstDay = new Date(today.getFullYear(), today.getMonth(), 1);
            
            document.getElementById('fromDate').valueAsDate = firstDay;
            document.getElementById('toDate').valueAsDate = today;
            
            loadAllData();
        });
        
        // Refresh button event listeners
        document.getElementById('refreshIncomeExpenseChart').addEventListener('click', function() {
            loadIncomeExpenseChart();
        });
        
        document.getElementById('refreshExpenseCategoryChart').addEventListener('click', function() {
            const dates = getFilterDates();
            if (dates) loadExpenseCategoryChart(dates);
        });
        
        document.getElementById('refreshTransactions').addEventListener('click', function() {
            loadRecentTransactions();
        });
        
        document.getElementById('refreshBudgets').addEventListener('click', function() {
            loadBudgetProgress();
        });
        
        // Load summary cards
        function loadSummaryCards(dates) {
            setLoading('summaryCards', true);
            
            // Fetch data from server
            fetch('dashboard/summary', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(dates)
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                const cardContainer = document.getElementById('summaryCards');
                
                // Build HTML for cards
                cardContainer.innerHTML = `
                    <!-- Income Card -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Income</h3>
                            <div class="card-icon income-bg">
                                <i class="fas fa-wallet"></i>
                            </div>
                        </div>
                        <div class="card-value" id="totalIncome">
                            \${formatCurrency(data.totalIncome)}
                        </div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <!-- Expense Card -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Expenses</h3>
                            <div class="card-icon expense-bg">
                                <i class="fas fa-shopping-cart"></i>
                            </div>
                        </div>
                        <div class="card-value" id="totalExpenses">
                        \${formatCurrency(data.totalExpenses)}
                        </div>
                        <div class="card-change negative-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <!-- Savings Card -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Savings</h3>
                            <div class="card-icon savings-bg">
                                <i class="fas fa-piggy-bank"></i>
                            </div>
                        </div>
                        <div class="card-value" id="totalSavings">
                        \${formatCurrency(data.totalSavings)}
                        </div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <!-- Transactions Card -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Transactions</h3>
                            <div class="card-icon transaction-bg">
                                <i class="fas fa-exchange-alt"></i>
                            </div>
                        </div>
                        <div class="card-value" id="transactionCount">
                        \${data.transactionCount}
                        </div>
                        <div class="card-change positive-change">
                        <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <!-- Assets Card -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Assets</h3>
                            <div class="card-icon asset-bg">
                                <i class="fas fa-landmark"></i>
                            </div>
                        </div>
                        <div class="card-value" id="totalAssets">
                        \${formatCurrency(data.totalAssets)}
                        </div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                        </div>
                    </div>
                    <!--Loans Card -->
                    <div class="card">
                    <div class="card-header">
                        <h3>Total Loans</h3>
                        <div class="card-icon asset-bg">
                            <i class="fas fa-credit-card"></i>
                        </div>
                    </div>
                    <div class="card-value" id="totalLoans">
                    \${formatCurrency(data.totalLoans)}
                    </div>
                </div>
                <!--Lending Card -->
                <div class="card">
                <div class="card-header">
                    <h3>Total Lendings</h3>
                    <div class="card-icon asset-bg">
                        <i class="fas fa-hand-holding-usd"></i>
                    </div>
                </div>
                <div class="card-value" id="totalLendings">
                \${formatCurrency(data.totalLendings)}
                </div>
            </div>
            <!--Borrowings Card-->
            <div class="card">
            <div class="card-header">
                <h3>Total Borrowings</h3>
                <div class="card-icon asset-bg">
                    <i class="fas fa-hand-holding"></i>
                </div>
            </div>
            <div class="card-value" id="totalBorrowings">
            \${formatCurrency(data.totalBorrowings)}
            </div>
        </div>
        
                    
                `;
            })
            .catch(error => {
                console.error('Error loading summary cards:', error);
                showError('Failed to load summary data');
                
                // Show default data
                document.getElementById('summaryCards').innerHTML = `
                    <!-- Default cards with placeholders -->
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Income</h3>
                            <div class="card-icon income-bg">
                                <i class="fas fa-wallet"></i>
                            </div>
                        </div>
                        <div class="card-value">₹ 0</div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Expenses</h3>
                            <div class="card-icon expense-bg">
                                <i class="fas fa-shopping-cart"></i>
                            </div>
                        </div>
                        <div class="card-value">₹ 0</div>
                        <div class="card-change negative-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Savings</h3>
                            <div class="card-icon savings-bg">
                                <i class="fas fa-piggy-bank"></i>
                            </div>
                        </div>
                        <div class="card-value">₹ 0</div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3>Transactions</h3>
                            <div class="card-icon transaction-bg">
                                <i class="fas fa-exchange-alt"></i>
                            </div>
                        </div>
                        <div class="card-value">0</div>
                        <div class="card-change">
                            <span>filtered period</span>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3>Total Assets</h3>
                            <div class="card-icon asset-bg">
                                <i class="fas fa-landmark"></i>
                            </div>
                        </div>
                        <div class="card-value">₹ 0</div>
                        <div class="card-change positive-change">
                            <i class="fas fa-arrow-up"></i>
                            <span>filtered period</span>
                        </div>
                    </div>
                `;
            });
        }
        
        // Chart instances
        let incomeExpenseChart = null;
        let expenseCategoryChart = null;
        
        // Load Income vs Expense Chart
        function loadIncomeExpenseChart() {
            // Clear previous chart if exists
            if (incomeExpenseChart) {
                incomeExpenseChart.destroy();
            }
            
            const ctx = document.getElementById('incomeExpenseChart').getContext('2d');
            ctx.canvas.height = 250;
            
            // Show loading on canvas
            ctx.fillStyle = '#f5f5f5';
            ctx.fillRect(0, 0, ctx.canvas.width, ctx.canvas.height);
            ctx.fillStyle = '#333';
            ctx.textAlign = 'center';
            ctx.fillText('Loading...', ctx.canvas.width / 2, ctx.canvas.height / 2);
            
            // Fetch data from server
            fetch('dashboard/income-expense-chart', {
                method: 'GET',
                headers: {
                    'Content-Type': 'application/json',
                },
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                // Create chart
                incomeExpenseChart = new Chart(ctx, {
                    type: 'bar',
                    data: {
                        labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun','Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                        datasets: [
                            {
                                label: 'Income',
                                data: data.income,
                                backgroundColor: 'rgba(46, 204, 113, 0.7)',
                                borderColor: 'rgba(46, 204, 113, 1)',
                                borderWidth: 1
                            },
                            {
                                label: 'Expenses',
                                data: data.expense,
                                backgroundColor: 'rgba(231, 76, 60, 0.7)',
                                borderColor: 'rgba(231, 76, 60, 1)',
                                borderWidth: 1
                            }
                        ]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: function(value) {
                                        return '₹' + value.toLocaleString('en-IN');
                                    }
                                }
                            }
                        },
                        plugins: {
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        return context.dataset.label + ': ₹' + context.raw.toLocaleString('en-IN');
                                    }
                                }
                            }
                        }
                    }
                });
            })
            .catch(error => {
                console.error('Error loading income vs expense chart:', error);
                showError('Failed to load income vs expense chart');
            });
        }
        
        // Load Expense Category Chart
        function loadExpenseCategoryChart(dates) {
            // Clear previous chart if exists
            if (expenseCategoryChart) {
                expenseCategoryChart.destroy();
            }
            
            const ctx = document.getElementById('expenseCategoryChart').getContext('2d');
            ctx.canvas.height = 250;
            
            // Show loading on canvas
            ctx.fillStyle = '#f5f5f5';
            ctx.fillRect(0, 0, ctx.canvas.width, ctx.canvas.height);
            ctx.fillStyle = '#333';
            ctx.textAlign = 'center';
            ctx.fillText('Loading...', ctx.canvas.width / 2, ctx.canvas.height / 2);
            
            // Fetch data from server
            fetch('dashboard/expense-category-chart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(dates)
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                // Create chart
                expenseCategoryChart = new Chart(ctx, {
                    type: 'doughnut',
                    data: {
                        labels: Object.keys(data),
                        datasets: [{
                            data: Object.values(data),
                            backgroundColor: [
                                'rgba(52, 152, 219, 0.7)',
                                'rgba(155, 89, 182, 0.7)',
                                'rgba(52, 73, 94, 0.7)',
                                'rgba(26, 188, 156, 0.7)',
                                'rgba(243, 156, 18, 0.7)',
                                'rgba(231, 76, 60, 0.7)'
                            ],
                            borderColor: [
                                'rgba(52, 152, 219, 1)',
                                'rgba(155, 89, 182, 1)',
                                'rgba(52, 73, 94, 1)',
                                'rgba(26, 188, 156, 1)',
                                'rgba(243, 156, 18, 1)',
                                'rgba(231, 76, 60, 1)'
                            ],
                            borderWidth: 1
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        const label = context.label || '';
                                        const value = context.raw;
                                        const total = context.dataset.data.reduce((acc, data) => acc + data, 0);
                                        const percentage = Math.round((value / total) * 100);
                                        return `\${label}: ₹\${value.toLocaleString('en-IN')} (\${percentage}%)`;
                                    }
                                }
                            }
                        }
                    }
                });
            })
            .catch(error => {
                console.error('Error loading expense category chart:', error);
                showError('Failed to load expense category chart');
            });
        }
        
        // Load Recent Transactions
        function loadRecentTransactions() {
            setLoading('transactionsContainer', true);
            createSkeletonLoaders('transactionsContainer', 3);
            
            // Fetch data from server
            fetch('dashboard/recent-transactions', {
                method: 'GET',
                headers: {
                    'Content-Type': 'application/json',
                },
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                const container = document.getElementById('transactionsContainer');
                
                if (data.length === 0) {
                    container.innerHTML = '<p class="text-center py-3">No transactions found for the selected period</p>';
                    return;
                }
                
                let html = '';
                data.forEach(transaction => {
                    html += `
                        <div class="transaction-item">
                            <div class="transaction-info">
                                <div class=\${(transaction.type === 'SVNG' || transaction.type === 'INCM') ? "transaction-categoryincome-bg" : "transaction-categoryexpense-bg"}>
                                    <i>\${(transaction.type === 'SVNG' || transaction.type === 'INCM') ? "+" : '-'}</i>
                                </div>
                                <div class="transaction-details">
                                    <h4>\${formatDateForDisplay(transaction.date)}</h4>
                                    
                                </div>
                            </div>
                            <div class=\${(transaction.type === 'SVNG' || transaction.type === 'INCM') ? 'transaction-amountincome-amount' : 'transaction-amountexpense-amount'}>
                            \${(transaction.type === 'SVNG' || transaction.type === 'INCM') ? '+' : '-'} \${formatCurrency(transaction.amount)}
                            </div>
                        </div>
                    `;
                });
                
                container.innerHTML = html;
            })
            .catch(error => {
                console.error('Error loading recent transactions:', error);
                showError('Failed to load recent transactions');
                
                // Show default data
                document.getElementById('transactionsContainer').innerHTML = `
                    <div class="transaction-item">
                        <div class="transaction-info">
                            <div class="transaction-category income-bg">
                                <i class="fas fa-wallet"></i>
                            </div>
                            <div class="transaction-details">
                                <h4>Salary</h4>
                                <div class="transaction-date">May 5, 2025</div>
                            </div>
                        </div>
                        <div class="transaction-amount income-amount">+ ₹3,500.00</div>
                    </div>
                    <div class="transaction-item">
                        <div class="transaction-info">
                            <div class="transaction-category expense-bg">
                                <i class="fas fa-shopping-cart"></i>
                            </div>
                            <div class="transaction-details">
                                <h4>Groceries</h4>
                                <div class="transaction-date">May 8, 2025</div>
                            </div>
                        </div>
                        <div class="transaction-amount expense-amount">- ₹125.50</div>
                    </div>
                    <div class="transaction-item">
                        <div class="transaction-info">
                            <div class="transaction-category expense-bg">
                                <i class="fas fa-home"></i>
                            </div>
                            <div class="transaction-details">
                                <h4>Rent</h4>
                                <div class="transaction-date">May 1, 2025</div>
                            </div>
                        </div>
                        <div class="transaction-amount expense-amount">- ₹1,200.00</div>
                    </div>
                `;
            });
        }
        
        // Load Budget Progress
        function loadBudgetProgress() {
            setLoading('budgetContainer', true);
            createSkeletonLoaders('budgetContainer', 4);
            
            // Fetch data from server
            fetch('budgets/budgetChartData', {
                method: 'GET',
                headers: {
                    'Content-Type': 'application/json',
                },
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                const container = document.getElementById('budgetContainer');
                
                if (data.length === 0) {
                    container.innerHTML = '<p class="text-center py-3">No budget data found for the selected period</p>';
                    return;
                }
                
                let html = '<div class="budget-progress">';
                data.forEach(budget => {
                    const percentage = (budget.expenseAmount / budget.budgetAmount) * 100;
                    let statusClass = 'budget-safe';
                    
                    if (percentage > 90) {
                        statusClass = 'budget-danger';
                    } else if (percentage > 70) {
                        statusClass = 'budget-warning';
                    }
                    
                    html += `
                        <div class="budget-category">
                            <div class="budget-header">
                                <span>\${budget.category}</span>
                                <span>\${formatCurrency(budget.expenseAmount)} / \${formatCurrency(budget.budgetAmount)}</span>
                            </div>
                            <div class="budget-bar">
                                <div class="budget-progress-bar \${statusClass}" style='width: '+\${Math.min(percentage, 100)}%></div>
                            </div>
                        </div>
                    `;
                });
                html += '</div>';
                
                container.innerHTML = html;
            })
            .catch(error => {
                console.error('Error loading budget progress:', error);
                showError('Failed to load budget progress');
              });
        }
        
        function getFirstTwoWords(str) {
            if (!str) return '';
            const words = str.trim().split(' ');
            return words.slice(0, 2).join(' ');
        }
        
        // Load Notifications
		function loadNotifications() {
		    const notificationList = document.getElementById('notificationList');
		    
		    // Show loading state
		    notificationList.innerHTML = '<p class="text-center py-3">Loading notifications...</p>';
		    
		    // Fetch notifications from the endpoint
		    fetch('notifications')
		        .then(response => {
		            if (!response.ok) {
		                throw new Error('Network response was not ok');
		            }
		            return response.json();
		        })
		        .then(notifications => {
		            if (notifications.length === 0) {
		                notificationList.innerHTML = '<p class="text-center py-3">No notifications</p>';
		                return;
		            }
		            
		            let html = '';
		            notifications.forEach(notification => {
		                html += `
		<div class="notification-item \${notification.read==false ? 'unread' : ''}">
		    <div class="notification-header">
		        <span class="notification-title">\${getFirstTwoWords(notification.message)}</span>
		        <span class="notification-time">\${formatDateForDisplay(notification.date)}</span>
		    </div>
		    <div class="notification-content">
		        \${notification.message}
		    </div>
		    <div class="notification-actions">
		        <span class="notification-btn-action mark-read-btn" data-id="\${notification.id}">Mark as read</span>
		        <span class="notification-btn-action dismiss-btn" data-id="\${notification.id}">Dismiss</span>
		    </div>
		</div>
		                `;
		            });
		            notificationList.innerHTML = html;
		            
		            // Add event listeners for notification actions
		            document.querySelectorAll('.mark-read-btn').forEach(btn => {
		                btn.addEventListener('click', function(e) {
		                    e.preventDefault();
		                    e.stopPropagation();
		                    const id = this.getAttribute('data-id');
		                    
		                    // Send API request to mark notification as read
		                    fetch(`notifications/read?id=\${id}`, {
		                        method: 'PUT',
		                        headers: {
		                            'Content-Type': 'application/json'
		                        }
		                    })
		                    .then(response => {
		                        if (response.ok) {
		                            const notificationItem = this.closest('.notification-item');
		                            notificationItem.classList.remove('unread');
		                            this.textContent = 'Marked as read';
		                            this.style.color = '#7f8c8d';
		                            this.style.pointerEvents = 'none';
		                            updateNotificationCount();
		                        } else {
		                            console.error('Failed to mark notification as read');
		                        }
		                    })
		                    .catch(error => {
		                        console.error('Error marking notification as read:', error);
		                    });
		                });
		            });
		            
		            document.querySelectorAll('.dismiss-btn').forEach(btn => {
		                btn.addEventListener('click', function(e) {
		                    e.preventDefault();
		                    e.stopPropagation();
		                    const id = this.getAttribute('data-id');
		                    
		                    // Send API request to dismiss notification
		                    fetch(`notifications/dismiss?id=\${id}`, {
		                        method: 'DELETE'
		                    })
		                    .then(response => {
		                        if (response.ok) {
		                            const notificationItem = this.closest('.notification-item');
		                            notificationItem.style.height = notificationItem.offsetHeight + 'px';
		                            // Animate removal
		                            setTimeout(() => {
		                                notificationItem.style.height = '0';
		                                notificationItem.style.opacity = '0';
		                                notificationItem.style.padding = '0';
		                                notificationItem.style.margin = '0';
		                                notificationItem.style.overflow = 'hidden';
		                                notificationItem.style.transition = 'all 0.3s ease';
		                                setTimeout(() => {
		                                    notificationItem.remove();
		                                    updateNotificationCount();
		                                    if (document.querySelectorAll('.notification-item').length === 0) {
		                                        notificationList.innerHTML = '<p class="text-center py-3">No notifications</p>';
		                                    }
		                                }, 300);
		                            }, 0);
		                        } else {
		                            console.error('Failed to dismiss notification');
		                        }
		                    })
		                    .catch(error => {
		                        console.error('Error dismissing notification:', error);
		                    });
		                });
		            });
		            
		            updateNotificationCount();
		        })
		        .catch(error => {
		            console.error('Error fetching notifications:', error);
		            notificationList.innerHTML = '<p class="text-center py-3">Failed to load notifications</p>';
		        });
		}
		
		// Update notification count
		function updateNotificationCount() {
		    const unreadCount = document.querySelectorAll('.notification-item.unread').length;
		    const badge = document.querySelector('.notification-badge');
		    if (unreadCount > 0) {
		        badge.style.display = 'flex';
		        badge.textContent = unreadCount;
		    } else {
		        badge.style.display = 'none';
		    }
		}
        
        // Handle responsive sidebar toggle
        document.addEventListener('DOMContentLoaded', function() {
            // Check if sidebar toggle exists
            const sidebarToggle = document.getElementById('sidebarToggle');
            if (sidebarToggle) {
                sidebarToggle.addEventListener('click', function() {
                    document.querySelector('.main-content').classList.toggle('sidebar-collapsed');
                });
            }
            
            // Handle responsive behavior
            function handleResize() {
                if (window.innerWidth <= 768) {
                    document.querySelector('.main-content').style.marginLeft = '0';
                } else {
                    document.querySelector('.main-content').style.marginLeft = '250px';
                }
            }
            
            window.addEventListener('resize', handleResize);
            handleResize();
        });
        
        setInterval(loadNotifications, 300000);
    </script>
</body>
</html>