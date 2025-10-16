<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.pft.model.User"%>
<%@ include file="../sidebar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Investments</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="<%=request.getContextPath() %>/js/chart.js"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Chart.js for graphs -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.7.0/chart.min.js"></script>
    <!-- Bootstrap JS and Popper.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/2.11.6/umd/popper.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.min.js"></script>
    <style>
        body {
            padding-left: 250px;
            background-color: #f7f9fc;
        }
        .main-content {
            padding: 20px;
        }
        .header {
            background-color: #2c3e50;
            color: white;
            padding: 15px 20px;
            margin-bottom: 20px;
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .header h1 {
            margin: 0;
            font-size: 1.8rem;
        }
        .header .btn {
            background-color: #3498db;
            border: none;
        }
        .header .btn:hover {
            background-color: #2980b9;
        }
        .card {
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            border: none;
            transition: transform 0.3s ease;
            height: 100%;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .profit {
            color: #2ecc71;
            font-weight: bold;
        }
        .loss {
            color: #e74c3c;
            font-weight: bold;
        }
        .chart-container {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        .form-section {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        @media (max-width: 991px) {
            body {
                padding-left: 0;
            }
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
                z-index: 1000;
            }
            .sidebar.active {
                transform: translateX(0);
            }
            .mobile-toggle {
                display: block !important;
            }
        }
        .sidebar {
            width: 250px;
            height: 100vh;
            background-color: #2c3e50;
            color: #ecf0f1;
            position: fixed;
            left: 0;
            top: 0;
            display: flex;
            flex-direction: column;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            z-index: 1000;
        }
        .sidebar-header {
            padding: 20px;
            background-color: #1a2530;
            text-align: center;
        }
        .sidebar-header h3 {
            margin: 0;
            color: #3498db;
            font-size: 1.8rem;
            margin-bottom: 15px;
        }
        .user-info {
            display: flex;
            align-items: center;
            margin-top: 10px;
        }
        .profile-img {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            margin-right: 10px;
        }
        .sidebar-nav {
            flex: 1;
            overflow-y: auto;
            padding-top: 10px;
        }
        .sidebar-nav ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sidebar-nav li {
            margin-bottom: 5px;
        }
        .sidebar-nav li a {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: #ecf0f1;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .sidebar-nav li a:hover {
            background-color: #34495e;
        }
        .sidebar-nav li.active a {
            background-color: #3498db;
            color: white;
        }
        .sidebar-nav li a i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }
        .sidebar-footer {
            padding: 15px 20px;
            background-color: #1a2530;
        }
        .sidebar-footer a {
            color: #ecf0f1;
            text-decoration: none;
            display: flex;
            align-items: center;
        }
        .sidebar-footer a i {
            margin-right: 10px;
        }
        .mobile-toggle {
            display: none;
            position: fixed;
            top: 10px;
            left: 10px;
            background-color: #2c3e50;
            color: white;
            border: none;
            border-radius: 5px;
            padding: 10px;
            z-index: 1001;
        }
        .investment-actions {
            display: flex;
            gap: 5px;
            margin-top: 10px;
        }
        .modal-content {
            border-radius: 8px;
        }
        .modal-header {
            background-color: #2c3e50;
            color: white;
            border-top-left-radius: 8px;
            border-top-right-radius: 8px;
        }
        .modal-footer {
            border-top: none;
        }
    </style>
</head>
<body>
    <%
    // Set the active page for the sidebar
    request.setAttribute("activePage", "investments");
    user  = (User) session.getAttribute("user");
    %>
    <!-- Mobile Toggle Button -->
    <button class="mobile-toggle" onclick="toggleSidebar()">
        <i class="fas fa-bars"></i>
    </button>

    <!-- Sidebar -->
  

    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        <div class="header">
            <h1><i class="fas fa-chart-line"></i> Investments</h1>
            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addInvestmentModal">
                <i class="fas fa-plus"></i> Add New Investment
            </button>
        </div>

        <!-- Chart Container -->
        <div class="chart-container">
            <canvas id="investmentChart"></canvas>
        </div>

        <!-- Investment Cards -->
        <div id="cards" class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4"></div>
    </div>

    <!-- Add/Edit Investment Modal -->
    <div class="modal fade" id="addInvestmentModal" tabindex="-1" aria-labelledby="investmentModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="investmentModalLabel">Add New Investment</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="investmentForm">
                        <input type="hidden" id="investmentId" value="">
                        <div class="mb-3">
                            <label for="name" class="form-label">Investment Name</label>
                            <input type="text" class="form-control" id="name" required>
                        </div>
                        <div class="mb-3">
                            <label for="amount" class="form-label">Buy Amount (₹)</label>
                            <input type="number" class="form-control" id="amount" required>
                        </div>
                        <div class="mb-3">
                            <label for="current" class="form-label">Current Value (₹)</label>
                            <input type="number" class="form-control" id="current" required>
                        </div>
                        <div class="mb-3">
                            <label for="date" class="form-label">Investment Date</label>
                            <input type="date" class="form-control" id="date" required>
                        </div>
                        <div class="mb-3">
                            <label for="desc" class="form-label">Description</label>
                            <textarea class="form-control" id="desc" rows="3"></textarea>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="saveInvestment">Save</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="deleteConfirmModalLabel">Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to delete this investment?
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-danger" id="confirmDelete">Delete</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Variables for storing investment data
        const baseUrl = '\${pageContext.request.contextPath}';
        const userId = <%= user.getId()%>; // Replace with logged-in user's ID
        let currentInvestmentId = null;
        let investmentsData = []; // Store all investments data

        // Toggle sidebar on mobile
        function toggleSidebar() {
            document.querySelector('.sidebar').classList.toggle('active');
        }

        // Format date for display
        function formatDateForDisplay(dateString) {
            const date = new Date(dateString);
            const day = String(date.getDate()).padStart(2, '0');
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const year = date.getFullYear();
            return `\${day}/\${month}/\${year}`;
        }

        // Format date for input fields
        function formatDate(dateString) {
            const date = new Date(dateString);
            const day = String(date.getDate()).padStart(2, '0');
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const year = date.getFullYear();
            return `\${year}-\${month}-\${day}`;
        }

        // Calculate profit/loss percentage
        function calculateProfitLoss(buyValue, currentValue) {
            const difference = currentValue - buyValue;
            const percentage = (difference / buyValue) * 100;
            return {
                value: difference.toFixed(2),
                percentage: percentage.toFixed(2),
                isProfit: difference >= 0
            };
        }

        // Load all investments
        function loadInvestments() {
            fetch(`investments/\${userId}`)
                .then(res => res.json())
                .then(data => {
                    investmentsData = data; // Store data for later use
                    const container = document.getElementById("cards");
                    container.innerHTML = '';
                    const labels = [], buyValues = [], currentValues = [];

                    data.forEach(inv => {
                        const profitLoss = calculateProfitLoss(inv.amount, inv.currentValue);
                        const profitLossClass = profitLoss.isProfit ? 'profit' : 'loss';
                        const profitLossIcon = profitLoss.isProfit ? 'fa-arrow-up' : 'fa-arrow-down';

                        container.innerHTML += `
                        <div class="col">
                            <div class="card">
                                <div class="card-header d-flex justify-content-between align-items-center">
                                    <h5 class="card-title mb-0">\${inv.name}</h5>
                                    <span class="badge \${profitLoss.isProfit ? 'bg-success' : 'bg-danger'}">
                                        <i class="fas \${profitLossIcon}"></i> \${profitLoss.percentage}%
                                    </span>
                                </div>
                                <div class="card-body">
                                    <div class="row mb-2">
                                        <div class="col-6">
                                            <small class="text-muted">Buy Value</small>
                                            <p class="mb-0">₹\${inv.amount.toLocaleString()}</p>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Current Value</small>
                                            <p class="mb-0">₹\${inv.currentValue.toLocaleString()}</p>
                                        </div>
                                    </div>
                                    <div class="row mb-2">
                                        <div class="col-6">
                                            <small class="text-muted">P/L</small>
                                            <p class="mb-0 \${profitLossClass}">₹\${profitLoss.value}</p>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Date</small>
                                            <p class="mb-0">\${formatDateForDisplay(inv.investmentDate)}</p>
                                        </div>
                                    </div>
                                    <p class="card-text small text-muted mt-2">\${inv.description}</p>
                                    <div class="investment-actions">
                                        <button class="btn btn-warning btn-sm" onclick="openEditModal(\${inv.id})">
                                            <i class="fas fa-edit"></i> Edit
                                        </button>
                                        <button class="btn btn-danger btn-sm" onclick="openDeleteModal(\${inv.id})">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>`;

                        labels.push(inv.name);
                        buyValues.push(inv.amount);
                        currentValues.push(inv.currentValue);
                    });

                    drawChart(labels, buyValues, currentValues);
                });
        }

        // Draw chart
        function drawChart(labels, buyValues, currentValues) {
            const ctx = document.getElementById('investmentChart').getContext('2d');
            if (window.chart) window.chart.destroy();
            window.chart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [
                        {
                            label: 'Buy Value',
                            data: buyValues,
                            backgroundColor: 'rgba(54, 162, 235, 0.7)',
                            borderColor: 'rgba(54, 162, 235, 1)',
                            borderWidth: 1
                        },
                        {
                            label: 'Current Value',
                            data: currentValues,
                            backgroundColor: 'rgba(75, 192, 192, 0.7)',
                            borderColor: 'rgba(75, 192, 192, 1)',
                            borderWidth: 1
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: { 
                        legend: { position: 'top' }, 
                        title: { 
                            display: true, 
                            text: 'Investment Comparison',
                            font: {
                                size: 16
                            }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            title: {
                                display: true,
                                text: 'Value (₹)'
                            }
                        }
                    }
                }
            });
        }

        // Open add investment modal
        document.querySelector('[data-bs-target="#addInvestmentModal"]').addEventListener('click', function() {
            document.getElementById('investmentModalLabel').textContent = 'Add New Investment';
            document.getElementById('investmentForm').reset();
            document.getElementById('investmentId').value = '';
            document.getElementById('saveInvestment').onclick = addInvestment;
        });

        // Open edit investment modal
        function openEditModal(id) {
            // Find the investment in our stored data
            const inv = investmentsData.find(item => item.id === id);
            if (!inv) return;
            
            document.getElementById('investmentModalLabel').textContent = 'Edit Investment';
            document.getElementById('investmentId').value = inv.id;
            document.getElementById('name').value = inv.name;
            document.getElementById('amount').value = inv.amount;
            document.getElementById('current').value = inv.currentValue;
            document.getElementById('date').value = formatDate(inv.investmentDate);
            document.getElementById('desc').value = inv.description || '';
            
            document.getElementById('saveInvestment').onclick = updateInvestment;
            
            const modal = new bootstrap.Modal(document.getElementById('addInvestmentModal'));
            modal.show();
        }

        // Open delete confirmation modal
        function openDeleteModal(id) {
            currentInvestmentId = id;
            const modal = new bootstrap.Modal(document.getElementById('deleteConfirmModal'));
            modal.show();
        }

        // Confirm delete
        document.getElementById('confirmDelete').addEventListener('click', function() {
            if (currentInvestmentId) {
                deleteInvestment(currentInvestmentId);
                const modal = bootstrap.Modal.getInstance(document.getElementById('deleteConfirmModal'));
                modal.hide();
            }
        });

        // Add investment
        function addInvestment() {
            const formData = new FormData();
            formData.append("userId", userId);
            formData.append("name", document.getElementById("name").value);
            formData.append("amount", document.getElementById("amount").value);
            formData.append("currentValue", document.getElementById("current").value);
            formData.append("investmentDate", document.getElementById("date").value);
            formData.append("description", document.getElementById("desc").value);
            
            fetch('investments', {
                method: 'POST',
                body: formData
            }).then(response => {
                if (response.ok) {
                    const modal = bootstrap.Modal.getInstance(document.getElementById('addInvestmentModal'));
                    modal.hide();
                    loadInvestments();
                    showAlert('Investment added successfully!', 'success');
                } else {
                    showAlert('Error adding investment!', 'danger');
                }
            });
        }

        // Update investment
        function updateInvestment() {
            const id = document.getElementById("investmentId").value;
            const formData = new FormData();
            formData.append("id", id);
            formData.append("userId", userId);
            formData.append("name", document.getElementById("name").value);
            formData.append("amount", document.getElementById("amount").value);
            formData.append("currentValue", document.getElementById("current").value);
            formData.append("investmentDate", document.getElementById("date").value);
            formData.append("description", document.getElementById("desc").value);
            
            fetch('investments', {
                method: 'PUT',
                body: formData
            }).then(response => {
                if (response.ok) {
                    const modal = bootstrap.Modal.getInstance(document.getElementById('addInvestmentModal'));
                    modal.hide();
                    loadInvestments();
                    showAlert('Investment updated successfully!', 'success');
                } else {
                    showAlert('Error updating investment!', 'danger');
                }
            });
        }

        // Delete investment
        function deleteInvestment(id) {
            fetch('investments/'+id, { method: 'DELETE' }).then(response => {
                if (response.ok) {
                    loadInvestments();
                    showAlert('Investment deleted successfully!', 'success');
                } else {
                    showAlert('Error deleting investment!', 'danger');
                }
            });
        }

        // Show alert
        function showAlert(message, type) {
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-\${type} alert-dismissible fade show`;
            alertDiv.role = 'alert';
            alertDiv.innerHTML = `
                \${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            `;
            
            document.querySelector('.main-content').prepend(alertDiv);
            
            // Auto dismiss after 3 seconds
            setTimeout(() => {
                const alert = bootstrap.Alert.getOrCreateInstance(alertDiv);
                alert.close();
            }, 3000);
        }

        // Load investments on page load
        document.addEventListener('DOMContentLoaded', function() {
            loadInvestments();
        });
    </script>
</body>
</html>