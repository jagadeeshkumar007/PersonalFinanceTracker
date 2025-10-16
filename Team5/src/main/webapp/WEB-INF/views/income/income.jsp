<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../sidebar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Income Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="<%=request.getContextPath() %>/js/chart.js"></script>
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
            --border-radius: 8px;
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

        .page-header {
            background-color: var(--dark-color);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
            border-radius: 0 0 var(--border-radius) var(--border-radius);
        }

        .page-header h1 {
            margin: 0;
            padding: 0 20px;
            font-size: 24px;
        }

        .containerin {
            width: 85%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 40px;
        }

        .card {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 20px;
            flex: 1 1 calc(33% - 10px);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .card-title {
            font-size: 1.2rem;
            color: var(--dark-color);
            margin-bottom: 15px;
        }

        .card-value {
            font-size: 2rem;
            font-weight: 600;
            color: var(--dark-color);
        }

        .chart-container {
            background-color: #fff;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-bottom: 40px;
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .chart-title {
            font-weight: 500;
            font-size: 1.8rem;
            color: var(--dark-color);
        }

        .chart-period-selector {
            display: flex;
            gap: 10px;
        }

        .period-button {
            background-color: #ECF0F1;
            border: 1px solid #BDC3C7;
            padding: 8px 20px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .period-button.active {
            background-color: #16A085;
            color: white;
        }

        .chart-canvas {
            height: 400px !important;
            width: 100% !important;
        }

        .action-buttons {
            text-align: right;
            margin-top: 20px;
        }

        .btn {
            background-color: #3498db;
            color: white;
            padding: 12px 24px;
            border-radius: 5px;
            font-size: 1rem;
            text-decoration: none;
            margin: 5px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #2980b9;
        }

        @media (max-width: 768px) {
            .card {
                flex: 1 1 100%;
            }

            .action-buttons {
                text-align: center;
            }
        }
    </style>
</head>
<body>
<button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>

<div class="page-header">
    <div class="containerin">
        <h1>Income Management</h1>
    </div>
</div>

<div class="container">
    <!-- Income Summary Cards -->
    <div class="card-container">
        <div class="card">
            <div class="card-title">Today's Income</div>
            <div class="card-value" id="todayIncome">₹ ${todayIncome}</div>
        </div>
        <div class="card">
            <div class="card-title">This Month's Income</div>
            <div class="card-value" id="monthIncome">₹ ${monthIncome}</div>
        </div>
        <div class="card">
            <div class="card-title">This Year's Income</div>
            <div class="card-value" id="yearIncome">₹ ${yearIncome}</div>
        </div>
    </div>

    <!-- Income Trend Chart -->
    <div class="chart-container">
        <div class="chart-header">
            <div class="chart-title">Income Trend</div>
            <div class="chart-period-selector">
                <button class="period-button" data-period="daily">Daily</button>
                <button class="period-button active" data-period="monthly">Monthly</button>
                <button class="period-button" data-period="yearly">Yearly</button>
            </div>
        </div>
        <canvas id="incomeChart" class="chart-canvas"></canvas>
    </div>

    <!-- Action Buttons -->
    <div class="action-buttons">
        <a href="income/incomeTransaction" class="btn">View All Income Transactions</a>
        <a href="income/addInc" class="btn">Add New Income</a>
    </div>
</div>

<script>
    function toggleSidebar() {
        document.querySelector('.sidebar').classList.toggle('show');
    }

    async function fetchIncomeData(period = 'monthly') {
        try {
            const response = await fetch(`income/chartData/\${period}`);
            const data = await response.json();
            return data;
        } catch (error) {
            console.error('Error fetching income data:', error);
        }
    }

    let incomeChart;

    function createChart(labels, data) {
        const ctx = document.getElementById('incomeChart').getContext('2d');

        if (incomeChart) {
            incomeChart.destroy();
        }

        incomeChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Income Trend',
                    data: data,
                    borderColor: '#16A085',
                    fill: false,
                    tension: 0.2
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    }

    document.querySelectorAll('.period-button').forEach(button => {
        button.addEventListener('click', async (e) => {
            document.querySelectorAll('.period-button').forEach(btn => btn.classList.remove('active'));
            e.target.classList.add('active');
            const period = e.target.dataset.period;
            const incomeData = await fetchIncomeData(period);
            createChart(incomeData.labels, incomeData.data);
        });
    });

    function formatCurrency(value) {
        return "₹" + value.toLocaleString();
    }

    let todayIncome = ${todayIncome};
    let monthIncome = ${monthIncome};
    let yearIncome = ${yearIncome};

    document.getElementById('todayIncome').textContent = formatCurrency(todayIncome);
    document.getElementById('monthIncome').textContent = formatCurrency(monthIncome);
    document.getElementById('yearIncome').textContent = formatCurrency(yearIncome);

    window.onload = async function () {
        const initialData = await fetchIncomeData('monthly');
        createChart(initialData.labels, initialData.data);
    };
</script>
</body>
</html>
