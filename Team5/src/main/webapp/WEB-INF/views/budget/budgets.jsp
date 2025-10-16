<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.pft.model.Budget" %>
<%@ page import="com.pft.model.Category" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ include file="../sidebar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Budget Management</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0-alpha1/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #3498db; /* Blue */
            --secondary-color: #2ecc71; /* Green */
            --danger-color: #e74c3c; /* Red */
            --warning-color: #f39c12; /* Yellow */
            --light-color: #ecf0f1;
            --dark-color: #2c3e50;
            --sidebar-width: 250px;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin-left: var(--sidebar-width);
            transition: margin-left 0.3s;
        }
        
        /* Main content container */
        .main-content {
            padding: 20px;
            transition: all 0.3s;
        }
        
        /* Page header */
        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px;
            margin-bottom: 30px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        .page-header h1 {
            margin: 0;
            font-size: 2rem;
            font-weight: 600;
        }
        
        /* Budget cards */
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            background: #ffffff;
            overflow: hidden;
            position: relative;
            height: 100%;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.15);
        }
        
        .card-body {
            padding: 1.5rem;
            position: relative;
            z-index: 2;
        }
        
        .card-title {
            font-size: 1.1rem;
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 10px;
        }
        
        .card-text {
            color: #555;
            font-size: 1.2rem;
            margin-bottom: 0.7rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .card-text i {
            width: 20px;
            text-align: center;
        }
        
        .card-text .budget-amount-icon {
            color: var(--primary-color);
        }
 
        .card-text .total-expense-icon {
            color: var(--danger-color);
        }
 
        .card-text .remaining-icon {
            color: var(--secondary-color);
        }
 
        .card-text .date-icon {
            color: var(--warning-color);
        }
        
        .card .btn {
            border-radius: 8px;
            font-weight: 500;
            padding: 8px 16px;
            font-size: 0.9rem;
        }
        
        .card .btn-success {
            background-color: var(--secondary-color);
            border: none;
        }
        
        .card .btn-success:hover {
            background-color: #27ae60;
        }
        
        .card .btn-danger {
            background-color: var(--danger-color);
            border: none;
        }
        
        .card .btn-danger:hover {
            background-color: #c0392b;
        }
        
        /* Card buttons wrapper */
        .card-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        
        /* Budget Form */
        .budget-form-container {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-top: 40px;
            margin-bottom: 40px;
        }
        
        .budget-form-container h2 {
            color: var(--dark-color);
            text-align: center;
            margin-bottom: 25px;
            font-weight: 600;
            font-size: 1.5rem;
        }
        
        .form-label {
            font-weight: 500;
            color: #555;
        }
        
        .form-control, .form-select {
            border-radius: 8px;
            padding: 10px 15px;
            border: 1px solid #ddd;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
        }
        
        /* Chart section */
        .chart-container {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin: 30px 0;
        }
        
        .chart-container h3 {
            text-align: center;
            margin-bottom: 20px;
            color: var(--dark-color);
            font-weight: 600;
        }
        
        /* Alert styling */
        .alert {
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        /* Modal styling */
        .modal-content {
            border-radius: 15px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .modal-header {
            border-bottom: none;
            padding: 20px 20px 0;
        }
        
        .modal-body {
            padding: 20px;
        }
        
        .modal-footer {
            border-top: none;
            padding: 0 20px 20px;
        }
        
         body {
            font-family: 'Roboto', sans-serif;
            background-color: #f8f8f8;
            margin: 0;
            padding-left: 250px; /* Default sidebar space */
            color: #333;
            transition: padding-left 0.3s ease;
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
        
        #budgetChart{
        	height:400px !important;
        }
    </style>
</head>
<body>
    <!-- Toggle sidebar button (visible on mobile) -->
    <button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>

    <div class="main-content">
        <div class="page-header">
            <h1>Monthly Budget Management</h1>
        </div>
        
        <div class="container-fluid">
            <!-- Alert Section -->
            <div class="row">
                <div class="col-12">
                    <%--  ALERT IF EXPENSE EXCEEDS BUDGET --%>
                    <%
                        List<Budget> budgets = (List<Budget>) request.getAttribute("budgets");
                        Map<Integer, String> categoryMap = (Map<Integer, String>) request.getAttribute("categoryMap");
                        Map<Integer, Double> categoryExpenses = (Map<Integer, Double>) request.getAttribute("categoryExpenses");
                        DecimalFormat df = new DecimalFormat("#.##");
             
                        if (budgets != null && !budgets.isEmpty()) {
                            for (Budget b : budgets) {
                                double budgetAmount = b.getAmount();
                                double totalExpense = categoryExpenses.getOrDefault(b.getCategoryId(), 0.0);
             
                                if (totalExpense > budgetAmount) {
                    %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <strong>Alert!</strong> You've exceeded the budget for
                        <strong><%= categoryMap.get(b.getCategoryId()) %></strong>!<br>
                        Budget: ₹<%= df.format(budgetAmount) %> | Expense: ₹<%= df.format(totalExpense) %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <%
                                }
                            }
                        }
                    %>
                </div>
            </div>
            
            <!-- Budget Cards Section -->
            <div class="row">
                <%
                    if (budgets != null && !budgets.isEmpty()) {
                        for (Budget b : budgets) {
                %>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100">
                        <div class="card-body d-flex flex-column">
                            <h3 class="card-title"><i class="fas fa-tag me-2"></i><%= categoryMap.get(b.getCategoryId()) %></h3>
                            <p class="card-text">
                                <i class="fas fa-wallet budget-amount-icon"></i>
                                <span><strong>Budget:</strong> ₹<%= b.getAmount() %></span>
                            </p>
                            <p class="card-text">
                                <i class="fas fa-credit-card total-expense-icon"></i>
                                <span><strong>Expense:</strong> ₹<%= df.format(categoryExpenses.get(b.getCategoryId())) %></span>
                            </p>
                            <p class="card-text">
                                <i class="fas fa-hand-holding-usd remaining-icon"></i>
                                <span><strong>Remaining:</strong> ₹<%= df.format(b.getAmount() - categoryExpenses.get(b.getCategoryId())) %></span>
                            </p>
                            <p class="card-text">
                                <i class="fas fa-calendar-day date-icon"></i>
                                <span><strong>Month:</strong> <%= b.getMonth().toString() %></span>
                            </p>
                            
                            <div class="card-actions mt-auto">
                            
                                <button style="margin-block-end:1rem" class="btn btn-success w-100 " onclick="openModal('<%= b.getId() %>', '<%= categoryMap.get(b.getCategoryId()) %>', '<%= b.getAmount() %>', '<%= b.getMonth().toString() %>')">
                                    <i class="fas fa-edit me-2"></i>Edit
                                </button>
                                <form action="budgets/deleteBudget?id=<%= b.getId() %>" method="post" class="w-100">
                                    <button type="submit" class="btn btn-danger w-100 ">
                                        <i class="fas fa-trash-alt me-2"></i>Delete
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="col-12 text-center py-5">
                    <div class="alert alert-info" role="alert">
                        <i class="fas fa-info-circle me-2"></i>No budgets available. Create your first budget below.
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            
            <!-- Chart Section -->
            <div class="row">
                <div class="col-12">
                    <div class="chart-container">
                        <h3><i class="fas fa-chart-bar me-2"></i>Budget vs Expense Overview</h3>
                        <canvas id="budgetChart" height="200"></canvas>
                    </div>
                </div>
            </div>
            
            <!-- Add Budget Form Section -->
            <div class="row justify-content-center">
                <div class="col-lg-8 col-md-10">
                    <div class="budget-form-container">
                        <h2><i class="fas fa-plus-circle me-2"></i>Add Budget Entry</h2>
                        <form method="POST" action="budgets/saveBudget">
                            <div class="mb-3">
                                <label for="categoryId" class="form-label">Category Name:</label>
                                <select name="categoryid" class="form-select" required>
                                    <%
                                        List<Category> categories = (List<Category>) request.getAttribute("categories");
                                        if (categories != null) {
                                            for (Category cat : categories) {
                                    %>
                                    <option value="<%= cat.getId() %>"><%= cat.getName() %></option>
                                    <%
                                            }
                                        }
                                    %>
                                </select>
                            </div>
                         
                            <div class="mb-3">
                                <label for="amount" class="form-label">Amount:</label>
                                <div class="input-group">
                                    <span class="input-group-text">₹</span>
                                    <input type="number" name="amount" class="form-control" placeholder="Enter amount" required />
                                </div>
                            </div>
                        
                         
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-save me-2"></i>Add Budget
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Edit Modal -->
    <div class="modal fade" id="editModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-edit me-2"></i>Edit Budget</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="budgets/updateBudget" method="post" id="editBudgetForm">
                        <input type="hidden" id="budgetId" name="id">
                        <div class="mb-3">
                            <label for="categoryName" class="form-label">Category</label>
                            <input id="categoryName" class="form-control-plaintext" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="amount" class="form-label">Amount</label>
                            <div class="input-group">
                                <span class="input-group-text">₹</span>
                                <input type="number" step="0.01" id="amount" name="amount" class="form-control" required>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-success w-100">
                            <i class="fas fa-check-circle me-2"></i>Update Budget
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
 
    <!-- Scripts -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0-alpha1/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.0/chart.umd.min.js"></script>
 
    <script>
    function toggleSidebar() {
        document.querySelector('.sidebar').classList.toggle('show');
    }
        // Budget Chart
        const labels = [
            <%
                int i = 0;
                if (budgets != null && !budgets.isEmpty()) {
                    for (Budget b : budgets) {
                        String label = categoryMap.get(b.getCategoryId());
            %>
            "<%= label %>"<%= (++i < budgets.size()) ? "," : "" %>
            <% }} %>
        ];
     
        const budgetData = [
            <%
                i = 0;
                if (budgets != null && !budgets.isEmpty()) {
                    for (Budget b : budgets) {
            %>
            <%= b.getAmount() %><%= (++i < budgets.size()) ? "," : "" %>
            <% }} %>
        ];
     
        const expenseData = [
            <%
                i = 0;
                if (budgets != null && !budgets.isEmpty()) {
                    for (Budget b : budgets) {
                        Double exp = categoryExpenses.get(b.getCategoryId());
                        if (exp == null) exp = 0.0;
            %>
            <%= exp %><%= (++i < budgets.size()) ? "," : "" %>
            <% }} %>
        ];
     
        // If we have budget data, initialize the chart
        if (labels.length > 0) {
            const ctx = document.getElementById('budgetChart').getContext('2d');
            new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [
                        {
                            label: 'Budget',
                            data: budgetData,
                            backgroundColor: '#3498db',
                            borderRadius: 5
                        },
                        {
                            label: 'Expense',
                            data: expenseData,
                            backgroundColor: '#e74c3c',
                            borderRadius: 5
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { position: 'top' },
                        title: {
                            display: true,
                            text: 'Budget vs Expense Comparison',
                            font: {
                                size: 16,
                                weight: 'bold'
                            }
                        }
                    },
                    scales: {
                        y: { 
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0, 0, 0, 0.05)'
                            }
                        },
                        x: {
                            grid: {
                                display: false
                            }
                        }
                    }
                }
            });
        }
        
        // Edit modal functionality
        function openModal(id, categoryName, amount, date) {
            const modal = new bootstrap.Modal(document.getElementById('editModal'));
            document.getElementById("budgetId").value = id;
            document.getElementById("amount").value = amount;
            document.getElementById("categoryName").value = categoryName;
            modal.show();
        }
        
        // Mobile sidebar toggle
        document.addEventListener('DOMContentLoaded', function() {
            const toggleButton = document.querySelector('.toggle-sidebar');
            const sidebar = document.querySelector('.sidebar');
            
            if (toggleButton && sidebar) {
                toggleButton.addEventListener('click', function() {
                    sidebar.classList.toggle('active');
                });
            }
            
            // Close sidebar when clicking outside on mobile
            document.addEventListener('click', function(event) {
                if (window.innerWidth <= 768 && 
                    !event.target.closest('.sidebar') && 
                    !event.target.closest('.toggle-sidebar') &&
                    sidebar.classList.contains('active')) {
                    sidebar.classList.remove('active');
                }
            });
        });
    </script>
</body>
</html>