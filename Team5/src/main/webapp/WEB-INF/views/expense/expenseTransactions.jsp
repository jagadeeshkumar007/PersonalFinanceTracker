<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Expense Transactions</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <script src="<%=request.getContextPath() %>/js/xlsx.full.min.js"></script>
    
    <style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #eef2f3;
	color: #333;
	margin: 0;
	padding: 20px;
}

.container {
	max-width: 1100px;
	margin: auto;
}

h1 {
	text-align: center;
	color: #2c3e50;
	margin-bottom: 30px;
}

.filter-container {
	background-color: #fff;
	padding: 20px;
	margin-bottom: 30px;
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

.filter-section {
	display: flex;
	flex-wrap: wrap;
	gap: 15px;
	margin-bottom: 15px;
	align-items: center;
}

.filter-section label {
	font-weight: bold;
	margin-right: 5px;
}

.filter-section input[type="date"], .filter-section select {
	padding: 8px 12px;
	font-size: 14px;
	border: 1px solid #ccc;
	border-radius: 5px;
}

.filter-section button {
	padding: 8px 16px;
	font-size: 14px;
	background-color: #2ecc71;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	transition: background 0.3s ease;
}

.filter-section button:hover {
	background-color: #27ae60;
}

.transaction-table {
	width: 100%;
	border-collapse: collapse;
	background-color: #ffffff;
	border-radius: 10px;
	overflow: hidden;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

.transaction-table th, .transaction-table td {
	padding: 14px 16px;
	text-align: center;
	border-bottom: 1px solid #f0f0f0;
}

.transaction-table th {
	background-color: #f8f9fa;
	font-weight: 600;
}

.transaction-table tbody tr:hover {
	background-color: #f4f6f8;
}

.action-buttons button {
	padding: 6px 10px;
	font-size: 14px;
	margin: 0 5px;
	border: none;
	border-radius: 5px;
	color: #fff;
	cursor: pointer;
}

.edit-btn {
	background-color: #3498db;
}

.edit-btn:hover {
	background-color: #2980b9;
}

.delete-btn {
	background-color: #e74c3c;
}

.delete-btn:hover {
	background-color: #c0392b;
}

.fa-solid {
	margin-right: 5px;
}

.pagination {
	text-align: center;
	margin-top: 20px;
}

.pagination button {
	margin: 0 4px;
	padding: 6px 12px;
	background-color: #ecf0f1;
	color: #333;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

.pagination button.active {
	background-color: #3498db;
	color: white;
}

.spinner {
	display: none;
	text-align: center;
	margin: 20px 0;
}

.spinner i {
	font-size: 24px;
	animation: spin 1s linear infinite;
}

#no-results {
	text-align: center;
	padding: 20px;
	font-style: italic;
	color: #7f8c8d;
	display: none;
}
.excel-btn-container {
    text-align: right;
    margin: 10px 0;
}

.excel-btn {
	background-color: #1d6f42;
	color: white;
	border: none;
	padding: 10px 16px;
	font-size: 14px;
	border-radius: 6px;
	cursor: pointer;
	margin: 10px 0;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	transition: background-color 0.3s ease;
}

.excel-btn i {
	font-size: 16px;
}

.excel-btn:hover {
	background-color: #155c35;
}

@
keyframes spin { 0% {
	transform: rotate(0deg);
}
100
%
{
transform
:
rotate(
360deg
);
}
}
</style>
</head>
<body>
<div style="text-align: right;">
  <a href="/PersonalFinanceTracker/expense" style="
      background-color: #007bff;
      color: white;
      text-decoration: none;
      padding: 10px 20px;
      font-size: 14px;
      border-radius: 5px;
      display: inline-block;
      cursor: pointer;
  ">
    Go to Dashboard
  </a>
</div>
<div class="container">
    <h1>Expense Transactions</h1>
 
    <div class="filter-container">
        <div class="filter-section">
            <label for="filter-date">Select a Date:</label>
            <input type="date" id="filter-date" />
            <select id="single-date-filter">
                <option value="day" selected>Day</option>
                <option value="month">Month</option>
                <option value="year">Year</option>
            </select>
            <select id="single-date-category">
                <option value="">Select category</option>
                <%
                Map<Integer,String> categoryMap = (Map<Integer,String>) request.getAttribute("categoryMap");
                              		for (int i : categoryMap.keySet()) {
                %>
                    <option value="<%=i%>"><%=categoryMap.get(i)%></option>
                <%
                }
                %>
            </select>
            <button id="single-date-filter-btn"><i class="fa-solid fa-filter"></i> Filter</button>
        </div>
 
        <div class="filter-section">
            <label for="start-date">From:</label>
            <input type="date" id="start-date" />
            <label for="end-date">To:</label>
            <input type="date" id="end-date" />
            <select id="range-date-category">
                <option value="">Select category</option>
                <%
                    for(int i : categoryMap.keySet()){
                %>
                    <option value="<%= i %>"><%= categoryMap.get(i) %></option>
                <%
                    }
                %>
            </select>
            <button id="date-range-filter-btn"><i class="fa-solid fa-filter"></i> Filter</button>
        </div>
    </div>
		<div class="excel-btn-container">
			<button id="download-excel" class="excel-btn">
				<i class="fa-solid fa-file-excel"></i> Download Excel
			</button>
		</div>

		<div class="spinner" id="loading-spinner">
        <i class="fa-solid fa-spinner"></i>
    </div>
    
    <div id="no-results">No transactions found</div>
 
    <table class="transaction-table" id="transaction-table">
        <thead>
            <tr>
                <th>Type</th>
                <th>Description</th>
                <th>Category</th>
                <th>Frequency</th>
                <th>Date</th>
                <th>Amount (₹)</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody id="transactions-body">
            <!-- Data will be loaded dynamically -->
        </tbody>
    </table>
 
    <!-- Pagination -->
    <div class="pagination" id="pagination-container">
        <!-- Pagination buttons will be added dynamically -->
    </div>
    <br>

</div>
 
<script>
    // Global variables
    const itemsPerPage = 10; // You can adjust this value
    let currentPage = 1;
    let totalPages = 1;
    let allTransactions = [];
    const categoryMap = {};
    
    // Load category map into JavaScript object
    <%
        for(int i : categoryMap.keySet()){
    %>
        categoryMap[<%= i %>] = "<%= categoryMap.get(i) %>";
    <%
        }
    %>
    
    // Initialize the page
    document.addEventListener('DOMContentLoaded', function() {
        // Set default date to today
        const today = new Date();
        const formattedDate = formatDateForInput(today);
        document.getElementById('filter-date').value = formattedDate;
        
        // Initial data load
        fetchSingleDateData();
        
        // Set up event listeners
        document.getElementById('single-date-filter-btn').addEventListener('click', fetchSingleDateData);
        document.getElementById('date-range-filter-btn').addEventListener('click', fetchDateRangeData);
    });
    
    function formatDateForInput(date) {
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        return `\${year}-\${month}-\${day}`;
    }
    
    function formatDateForDisplay(dateString) {
        const date = new Date(dateString);
        const day = String(date.getDate()).padStart(2, '0');
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const year = date.getFullYear();
        return `\${day}/\${month}/\${year}`;
    }
    
    function showLoading() {
        document.getElementById('loading-spinner').style.display = 'block';
        document.getElementById('transaction-table').style.display = 'none';
        document.getElementById('pagination-container').style.display = 'none';
        document.getElementById('no-results').style.display = 'none';
    }
    
    function hideLoading() {
        document.getElementById('loading-spinner').style.display = 'none';
        document.getElementById('transaction-table').style.display = 'table';
        document.getElementById('pagination-container').style.display = 'block';
    }
    
    function showNoResults() {
        document.getElementById('transaction-table').style.display = 'none';
        document.getElementById('pagination-container').style.display = 'none';
        document.getElementById('no-results').style.display = 'block';
    }
    
    function fetchSingleDateData() {
        showLoading();
        
        const filterDate = document.getElementById('filter-date').value;
        const filterType = document.getElementById('single-date-filter').value;
        const categoryId = document.getElementById('single-date-category').value;
        
        fetch('expenseTransactions', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                filterDate: filterDate,
                singleDateFilter: filterType,
                singleDateCategory: categoryId
            })
        })
        .then(response => response.json())
        .then(data => {
            allTransactions = data;
            displayTransactions(data);
        })
        .catch(error => {
            console.error('Error fetching data:', error);
            hideLoading();
            showNoResults();
        });
    }
    
    function fetchDateRangeData() {
        showLoading();
        
        const startDate = document.getElementById('start-date').value;
        const endDate = document.getElementById('end-date').value;
        const categoryId = document.getElementById('range-date-category').value;
        
        if (!startDate || !endDate) {
            alert('Please select both start and end dates');
            hideLoading();
            return;
        }
        
        fetch('expenseTransactionsRange', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                startDate: startDate,
                endDate: endDate,
                rangeDateCategory: categoryId
            })
        })
        .then(response => response.json())
        .then(data => {
            allTransactions = data;
            displayTransactions(data);
        })
        .catch(error => {
            console.error('Error fetching data:', error);
            hideLoading();
            showNoResults();
        });
    }
    
    function displayTransactions(transactions) {
        if (!transactions || transactions.length === 0) {
            hideLoading();
            showNoResults();
            return;
        }
        
        totalPages = Math.ceil(transactions.length / itemsPerPage);
        renderPage(currentPage);
        renderPagination();
        hideLoading();
    }
    
    function renderPage(page) {
        currentPage = page;
        const startIndex = (page - 1) * itemsPerPage;
        const endIndex = startIndex + itemsPerPage;
        const transactionsToShow = allTransactions.slice(startIndex, endIndex);
        
        const tbody = document.getElementById('transactions-body');
        tbody.innerHTML = '';

        transactionsToShow.forEach(transaction => {
            const tr = document.createElement('tr');
            
            // Create cells manually instead of using template literals
            let typeCell = document.createElement('td');
            typeCell.textContent = transaction.type;
            tr.appendChild(typeCell);
            
            let descCell = document.createElement('td');
            descCell.textContent = transaction.description;
            tr.appendChild(descCell);
            
            let categoryCell = document.createElement('td');
            categoryCell.textContent = categoryMap[transaction.categoryId];
            tr.appendChild(categoryCell);
            
            let freqCell = document.createElement('td');
            freqCell.textContent = transaction.frequency;
            tr.appendChild(freqCell);
            
            let dateCell = document.createElement('td');
            dateCell.textContent = formatDateForDisplay(transaction.date);
            tr.appendChild(dateCell);
            
            let amountCell = document.createElement('td');
            amountCell.textContent = '₹' + transaction.amount;
            tr.appendChild(amountCell);
            
            let actionsCell = document.createElement('td');
            actionsCell.className = 'action-buttons';
            
            // Edit button
            let editBtn = document.createElement('button');
            editBtn.className = 'edit-btn';
            editBtn.innerHTML = '<i class="fa-solid fa-pen-to-square"></i>';
            editBtn.setAttribute('data-id', transaction.id);
            editBtn.onclick = function() {
                editTransaction(transaction);
            };
            
            // Delete button
            let deleteBtn = document.createElement('button');
            deleteBtn.className = 'delete-btn';
            deleteBtn.innerHTML = '<i class="fa-solid fa-trash"></i>';
            deleteBtn.onclick = function() {
                deleteTransaction({id: transaction.id, type: transaction.type});
            };
            
            actionsCell.appendChild(editBtn);
            actionsCell.appendChild(deleteBtn);
            tr.appendChild(actionsCell);
            
            tbody.appendChild(tr);
        });
        renderPagination();
    }
    
    function renderPagination() {
        const paginationContainer = document.getElementById('pagination-container');
        paginationContainer.innerHTML = '';
        
        if (totalPages <= 1) {
            return;
        }
        
        for (let i = 1; i <= totalPages; i++) {
            const button = document.createElement('button');
            button.textContent = i;
            if (i === currentPage) {
                button.classList.add('active');
            }
            button.addEventListener('click', () => renderPage(i));
            paginationContainer.appendChild(button);
        }
    }
    
    function editTransaction(transaction) {
        // Create a new object with only the required properties to avoid circular references
        const transactionData = {
            id: transaction.id,
            userId: transaction.userId,
            categoryId: transaction.categoryId,
            amount: transaction.amount,
            type: transaction.type,
            date: transaction.date,
            frequency: transaction.frequency,
            description: transaction.description
        };
        
        fetch('editExp', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(transactionData)
        })
        .then(response => {
            if (response.ok) {
                return response.text();
            } else {
                throw new Error('Failed to send transaction');
            }
        })
        .then(() => {
            window.location.href = 'editExpensePage';
        })
        .catch(error => {
            console.error('Error:', error);
            alert('Error updating transaction. Please try again.');
        });
    }
    
    function deleteTransaction(transaction) {
        if (confirm('Are you sure you want to delete this transaction?')) {
            fetch('deleteExp', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(transaction)
            })
            .then(response => {
                if (response.ok) {
                    return response.text();
                } else {
                    throw new Error('Failed to delete transaction');
                }
            })
            .then(() => {
                // Refresh the current view
                if (document.getElementById('start-date').value && document.getElementById('end-date').value) {
                    fetchDateRangeData();
                } else {
                    fetchSingleDateData();
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error deleting transaction. Please try again.');
            });
        }
    }
    document.getElementById('download-excel').addEventListener('click', function () {
        if (allTransactions.length === 0) {
            alert("No transactions to export.");
            return;
        }

        const exportData = allTransactions.map(txn => ({
            "Type": txn.type,
            "Description": txn.description,
            "Category": categoryMap[txn.categoryId],
            "Frequency": txn.frequency,
            "Date": formatDateForDisplay(txn.date),
            "Amount": txn.amount
        }));

        const worksheet = XLSX.utils.json_to_sheet(exportData);
        const workbook = XLSX.utils.book_new();
        XLSX.utils.book_append_sheet(workbook, worksheet, "Expense Transactions");

        XLSX.writeFile(workbook, "Expense_Transactions.xlsx");
    });
</script>
 
</body>
</html>