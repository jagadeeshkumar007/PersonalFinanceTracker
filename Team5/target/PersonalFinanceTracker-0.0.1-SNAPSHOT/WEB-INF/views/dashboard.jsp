<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Finance Dashboard</title>
 <script src="<%=request.getContextPath() %>/js/chart.js"></script>
  <style>
    body {	
      font-family: Arial, sans-serif;
      background: #f0f2f5;
      margin: 0;
      padding: 0;
    }
 
    header {
      background: #2c3e50;
      color: white;
      padding: 1rem;
      text-align: center;
    }
 
    .container {
      padding: 2rem;
    }
 
    .metrics {
      display: flex;
      gap: 2rem;
      justify-content: space-around;
      flex-wrap: wrap;
    }
 
    .card {
      background: white;
      padding: 1rem;
      border-radius: 10px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
      width: 200px;
      text-align: center;
    }
 
    .charts {
      margin-top: 2rem;
      display: flex;
      gap: 2rem;
      flex-wrap: wrap;
    }
 
    canvas {
      background: white;
      padding: 1rem;
      border-radius: 10px;
    }
 
    .actions {
      margin-top: 2rem;
    }
 
    .actions form {
      display: inline-block;
      margin-right: 1rem;
    }
 
    button {
      background-color: #3498db;
      color: white;
      border: none;
      padding: 10px 20px;
      font-size: 1rem;
      border-radius: 5px;
      cursor: pointer;
    }
 
    button:hover {
      background-color: #2980b9;
    }
  </style>
</head>
<body>
  <header>
    <h1>Personal Finance Dashboard</h1>
  </header>
 
  <div class="container">
    <!-- Important Counts -->
    <div class="metrics" id="metrics">
      <div class="card" id="incomeCard">Loading...</div>
      <div class="card" id="expensesCard"></div>
      <div class="card" id="savingsCard"></div>
      <div class="card" id="netWorthCard"></div>
    </div>
 
    <!-- Graphs -->
    <div class="charts">
      <canvas id="incomeExpenseChart" width="400" height="200"></canvas>
      <canvas id="categoryChart" width="400" height="200"></canvas>
    </div>
 
    <!-- Quick Actions -->
    <div class="actions">
      <form action="/add-income" method="get">
        <button type="submit">Add Income</button>
      </form>
      <form action="/add-expense" method="get">
        <button type="submit">Add Expense</button>
      </form>
    </div>
  </div>
 
  <script>
  
  
  
    async function loadMetrics() {
      const res = await fetch('/api/dashboard/summary');
      const data = await res.json();
 
      document.getElementById('incomeCard').innerHTML = `<h3>Total Income</h3><p>₹${data.totalIncome}</p>`;
      document.getElementById('expensesCard').innerHTML = `<h3>Total Expenses</h3><p>₹${data.totalExpenses}</p>`;
      document.getElementById('savingsCard').innerHTML = `<h3>Total Savings</h3><p>₹${data.totalSavings}</p>`;
      document.getElementById('netWorthCard').innerHTML = `<h3>Net Worth</h3><p>₹${data.totalAssets}</p>`;
    }
 
    async function loadCharts() {
      const res = await fetch('/api/dashboard/charts');
      const chartData = await res.json();
 
      // Income vs Expense Line Chart
      new Chart(document.getElementById('incomeExpenseChart'), {
        type: 'line',
        data: {
          labels: chartData.months,
          datasets: [
            {
              label: 'Income',
              data: chartData.income,
              borderColor: 'green',
              fill: false
            },
            {
              label: 'Expenses',
              data: chartData.expenses,
              borderColor: 'red',
              fill: false
            }
          ]
        }
      });
 
      // Spending by Category Pie Chart
      new Chart(document.getElementById('categoryChart'), {
        type: 'doughnut',
        data: {
          labels: chartData.categories,
          datasets: [{
            data: chartData.categoryTotals,
            backgroundColor: ['#ff6384', '#36a2eb', '#ffce56', '#9b59b6', '#2ecc71']
          }]
        }
      });
    }
 
    loadMetrics();
    loadCharts();
  </script>
</body>
</html>