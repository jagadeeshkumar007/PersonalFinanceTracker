<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Income Dashboard</title>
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
        padding: 0;
        color: #333;
    }
    
      .containerin {
            width: 85%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header Styles */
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

     .chart-title {
        font-weight: 500;
        font-size: 1.8rem;
        color: var(--dark-color);
        margin-bottom: 20px;
    }

    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }

    /* Card Container */
    .card-container {
        display: flex;
        justify-content: space-between;
        gap: 10px; /* Add space between cards */
        margin-bottom: 40px;
    }

    .card {
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        padding: 20px;
        width: 23%; /* Decreased width of cards */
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
        font-size: 2rem; /* Reduced font size for value */
        font-weight: 600;
        color: var(--dark-color);
    }

    /* Chart Container */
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

    /* Action Buttons */
    .action-buttons {
        text-align: right;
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
    </style>
    <script src="<%=request.getContextPath() %>/js/chart.js"></script>
</head>
<body>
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
                <div class="card-value">₹ ${todayIncome}</div>
            </div>
            <div class="card">
                <div class="card-title">This Month's Income</div>
                <div class="card-value">₹ ${monthIncome}</div>
            </div>
            <div class="card">
                <div class="card-title">This Year's Income</div>
                <div class="card-value">₹ ${yearIncome}</div>
            </div>
        </div>

        <!-- Income Trend Chart -->
        <div class="chart-container">
            <div class="chart-header">
                <div class="chart-title">Income Trend</div>
                <div class="chart-period-selector">
                    <button class="period-button active" data-period="daily">Daily</button>
                    <button class="period-button" data-period="monthly">Monthly</button>
                    <button class="period-button" data-period="yearly">Yearly</button>
                </div>
            </div>
            <canvas id="incomeChart" class="chart-canvas"></canvas>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <a href="incomeTransactions" class="btn">View All Income Transactions</a>
            <a href="/income/add" class="btn">Add New Income</a>
        </div>
    </div>

    <script>
        // Fetch data from your API
        async function fetchIncomeData(period = 'daily') {
            try {
                const response = await fetch(`income/chartData/\${period}`); // Correct template literal
                const data = await response.json();
                return data;
            } catch (error) {
                console.error('Error fetching income data:', error);
            }
        }

        // Initialize chart.js
        let incomeChart;

        function createChart(labels, data) {
            const ctx = document.getElementById('incomeChart').getContext('2d');

            if (incomeChart) {
                incomeChart.destroy(); // Destroy the old chart before creating a new one
            }

            incomeChart = new Chart(ctx, {
                type: 'line', // 'bar' or 'line' depending on preference
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Income Trend',
                        data: data,
                        borderColor: '#16A085', // Stylish green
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

        // Button click event handler to change period (daily, monthly, yearly)
        document.querySelectorAll('.period-button').forEach(button => {
            button.addEventListener('click', async (e) => {
                // Remove active class from all buttons
                document.querySelectorAll('.period-button').forEach(btn => btn.classList.remove('active'));
                // Add active class to the clicked button
                e.target.classList.add('active');
                const period = e.target.dataset.period;
                
                // Fetch new data for the selected period
                const incomeData = await fetchIncomeData(period);
                
                // Update the chart with the new data
                createChart(incomeData.labels, incomeData.data); // Assuming incomeData has labels and data
            });
        });

        // Initial data load (default period = 'daily')
        window.onload = async function() {
            const initialData = await fetchIncomeData('daily');
            createChart(initialData.labels, initialData.data);
        }
    </script>
</body>
</html>
