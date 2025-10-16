<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="../sidebar.jsp"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Filter Transactions</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<!-- Font Awesome CDN -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	crossorigin="anonymous" />
<!-- SheetJS Library -->
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

<style>
:root {
	--primary-color: #3498db;
	--secondary-color: #2ecc71;
	--danger-color: #e74c3c;
	--warning-color: #f39c12;
	--dark-color: #2c3e50;
	--light-color: #ecf0f1;
	--border-radius: 8px;
}

body {
	font-family: Arial, sans-serif;
	margin: 0;
	background-color: #f8f9fa;
	display: flex;
	flex-direction: row;
	min-height: 100vh;
}

.main-content {
	margin-left: 250px;
	padding: 30px 40px;
	flex-grow: 1;
	background-color: var(--light-color);
}

@media ( max-width : 768px) {
	.main-content {
		margin-left: 0;
		padding: 20px;
		width: 100%;
	}
}

.page-header {
	background-color: var(--dark-color);
	color: white;
	padding: 20px;
	text-align: center;
	font-size: 24px;
	font-weight: bold;
	border-radius: var(--border-radius);
	margin-bottom: 30px;
}

.container {
	background-color: white;
	padding: 25px 30px;
	border-radius: var(--border-radius);
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	max-width: 1000px;
	margin: auto;
}

.filter-container {
	margin-bottom: 20px;
}

.filter-section label {
	margin-right: 10px;
	font-weight: bold;
	color: #333;
}

.filter-section select, .filter-section input[type="date"] {
	padding: 8px 12px;
	margin-right: 10px;
	border-radius: var(--border-radius);
	border: 1px solid #ccc;
	font-size: 14px;
}

#filter-button {
	background-color: var(--primary-color);
	color: white;
	border: none;
	padding: 8px 16px;
	border-radius: var(--border-radius);
	cursor: pointer;
}

#filter-button:hover {
	background-color: #2980b9;
}

.download-btn {
	background-color: #27ae60;
	color: white;
	padding: 8px 16px;
	border: none;
	border-radius: var(--border-radius);
	cursor: pointer;
	font-size: 14px;
	margin-bottom: 20px;
}

.download-btn:hover {
	background-color: #229954;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 15px;
	background-color: white;
}

th, td {
	padding: 12px 15px;
	border: 1px solid #ddd;
	text-align: left;
}

th {
	background-color: var(--primary-color);
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

.no-transactions {
	text-align: center;
	color: #999;
	font-style: italic;
}

.pagination, .page-info {
	text-align: center;
	margin-top: 15px;
}

.toggle-sidebar-btn {
	display: none;
}

@media ( max-width : 768px) {
	.toggle-sidebar-btn {
		display: block;
		position: fixed;
		top: 10px;
		left: 10px;
		background-color: var(--primary-color);
		color: white;
		padding: 10px;
		border: none;
		border-radius: 4px;
		cursor: pointer;
		z-index: 1000;
	}
}
.action-buttons {
   text-align: center;
   margin-bottom: 20px;
}
	

</style>
</head>

<body>
	<button class="toggle-sidebar-btn" onclick="toggleSidebar()">☰</button>

	<div class="main-content">
		<div class="page-header">Transactions</div>

		<div class="container">
			<!-- Filter Section -->
			<div class="filter-container">
				<div class="filter-section">
					<label for="type">Select Type:</label> <select id="type-filter">
						<option value="">--Select--</option>
						<option value="INCM">Income</option>
						<option value="EXPN">Expense</option>
						<option value="SVNG">Savings</option>
					</select> <label for="from-date">From Date:</label> <input type="date"
						id="from-date"> <label for="to-date">To Date:</label> <input
						type="date" id="to-date">

					<button id="filter-button">
						<i class="fa-solid fa-filter"></i> Filter
					</button>
				</div>
			</div>

			<!-- Export Button -->
			<div class="action-buttons">
				<button id="download-excel" class="download-btn">
					<i class="fa-solid fa-file-excel"></i> Export to Excel
				</button>
			</div>

			<h3>Filtered Transactions</h3>

			<div class="loader" id="loader"></div>

			<table>
				<thead>
					<tr>
						<th>Date</th>
						<th>Amount</th>
						<th>Type</th>
						<th>user Name</th>
					</tr>
				</thead>
				<tbody id="transactions-table-body">
					<tr>
						<td colspan="3" class="no-transactions">No transactions found
							for the given filters.</td>
					</tr>
				</tbody>
			</table>

			<div class="pagination" id="pagination-controls"></div>
			<div class="page-info" id="page-info"></div>
		</div>
	</div>




	<script>
    
    function toggleSidebar() {
        document.querySelector('.sidebar').classList.toggle('show');
    }
        // Store all transactions for Excel export
        let allTransactions = [];
        let currentPage = 1;
        const pageSize = 10; // Number of transactions per page
        
        // Type to display format mapping
        const typeDisplayMap = {
            'INCM': 'Income',
            'EXPN': 'Expense',
            'SVNG': 'Savings'
        };
        
        // Format date for display (YYYY-MM-DD to DD/MM/YYYY)
            function formatDateForDisplay(dateString) {
		        const date = new Date(dateString);
		        const day = String(date.getDate()).padStart(2, '0');
		        const month = String(date.getMonth() + 1).padStart(2, '0');
		        const year = date.getFullYear();
		        return `\${day}/\${month}/\${year}`;
		    }
        
        // Fetch transactions based on filters
        function fetchTransactions() {
            const type = document.getElementById('type-filter').value;
            const fromDate = document.getElementById('from-date').value;
            const toDate = document.getElementById('to-date').value;
            
            // Reset to first page when filtering
            currentPage = 1;
            
            // Show loader
            document.getElementById('loader').style.display = 'block';
            
            // Build query parameters
            let queryParams = new URLSearchParams();
            if (type) queryParams.append('type', type);
            if (fromDate) queryParams.append('from', fromDate);
            if (toDate) queryParams.append('to', toDate);
            
            // Fetch data from API
            fetch(`api/transactions?\${queryParams.toString()}`)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Network response was not ok');
                    }
                    return response.json();
                })
                .then(data => {
                    // Store all transactions for Excel export
                    allTransactions = data;
                    
                    // Update the table with the fetched data
                    updatePagination();
                    displayTransactionsForPage(currentPage);
                })
                .catch(error => {
                    console.error('Error fetching transactions:', error);
                    const tableBody = document.getElementById('transactions-table-body');
                    tableBody.innerHTML = `
                        <tr>
                            <td colspan="3" class="no-transactions">Error loading transactions. Please try again.</td>
                        </tr>
                    `;
                    document.getElementById('pagination-controls').innerHTML = '';
                    document.getElementById('page-info').innerHTML = '';
                })
                .finally(() => {
                    // Hide loader
                    document.getElementById('loader').style.display = 'none';
                });
        }
        
        // Update pagination controls
        function updatePagination() {
            const totalPages = Math.ceil(allTransactions.length / pageSize);
            const paginationControls = document.getElementById('pagination-controls');
            const pageInfo = document.getElementById('page-info');
            
            // Clear existing pagination
            paginationControls.innerHTML = '';
            
            if (totalPages <= 1) {
                pageInfo.innerHTML = allTransactions.length > 0 ? 
                    `Showing all \${allTransactions.length} transaction(s)` : '';
                return;
            }
            
            // Previous button
            const prevButton = document.createElement('button');
            prevButton.innerHTML = '<i class="fas fa-chevron-left"></i>';
            prevButton.disabled = currentPage === 1;
            prevButton.addEventListener('click', () => {
                if (currentPage > 1) {
                    currentPage--;
                    displayTransactionsForPage(currentPage);
                    updatePagination();
                }
            });
            paginationControls.appendChild(prevButton);
            
            // Page buttons (show max 5 pages with ellipsis)
            const createPageButton = (page) => {
                const button = document.createElement('button');
                button.textContent = page;
                button.classList.toggle('active', page === currentPage);
                button.addEventListener('click', () => {
                    currentPage = page;
                    displayTransactionsForPage(currentPage);
                    updatePagination();
                });
                return button;
            };
            
            // Logic to show limited page numbers with ellipsis
            if (totalPages <= 5) {
                // Show all pages if 5 or fewer
                for (let i = 1; i <= totalPages; i++) {
                    paginationControls.appendChild(createPageButton(i));
                }
            } else {
                // Show first page
                paginationControls.appendChild(createPageButton(1));
                
                // Show ellipsis or pages
                if (currentPage > 3) {
                    const ellipsis = document.createElement('button');
                    ellipsis.textContent = '...';
                    ellipsis.disabled = true;
                    paginationControls.appendChild(ellipsis);
                }
                
                // Show pages around current page
                const startPage = Math.max(2, currentPage - 1);
                const endPage = Math.min(totalPages - 1, currentPage + 1);
                
                for (let i = startPage; i <= endPage; i++) {
                    if (i > 1 && i < totalPages) {
                        paginationControls.appendChild(createPageButton(i));
                    }
                }
                
                // Show ellipsis if needed
                if (currentPage < totalPages - 2) {
                    const ellipsis = document.createElement('button');
                    ellipsis.textContent = '...';
                    ellipsis.disabled = true;
                    paginationControls.appendChild(ellipsis);
                }
                
                // Show last page
                paginationControls.appendChild(createPageButton(totalPages));
            }
            
            // Next button
            const nextButton = document.createElement('button');
            nextButton.innerHTML = '<i class="fas fa-chevron-right"></i>';
            nextButton.disabled = currentPage === totalPages;
            nextButton.addEventListener('click', () => {
                if (currentPage < totalPages) {
                    currentPage++;
                    displayTransactionsForPage(currentPage);
                    updatePagination();
                }
            });
            paginationControls.appendChild(nextButton);
            
            // Update page info text
            const startItem = (currentPage - 1) * pageSize + 1;
            const endItem = Math.min(currentPage * pageSize, allTransactions.length);
            pageInfo.innerHTML = `Showing \${startItem}-\${endItem} of \${allTransactions.length} transaction(s)`;
        }
        
        // Display transactions for the current page
        function displayTransactionsForPage(page) {
            const tableBody = document.getElementById('transactions-table-body');
            const startIndex = (page - 1) * pageSize;
            const endIndex = Math.min(startIndex + pageSize, allTransactions.length);
            
            if (allTransactions && allTransactions.length > 0) {
                let html = '';
                for (let i = startIndex; i < endIndex; i++) {
                    const txn = allTransactions[i];
                    html += `
                        <tr>
                            <td>\${formatDateForDisplay(txn.date)}</td>
                            <td>₹\${txn.amount}</td>
                            <td>\${typeDisplayMap[txn.type] || txn.type}</td>
                            <td>\${txn.userName}</td>
                        </tr>
                    `;
                }
                tableBody.innerHTML = html;
            } else {
                tableBody.innerHTML = `
                    <tr>
                        <td colspan="3" class="no-transactions">No transactions found for the given filters.</td>
                    </tr>
                `;
            }
        }
        
        // Add event listeners
        document.addEventListener('DOMContentLoaded', function() {
            // Initial fetch on page load
            fetchTransactions();
            
            // Add event listener for filter button
            document.getElementById('filter-button').addEventListener('click', fetchTransactions);
            
            // Add event listener for Excel download button
            document.getElementById('download-excel').addEventListener('click', function() {
                if (allTransactions.length === 0) {
                    alert("No transactions to export.");
                    return;
                }
                
                const exportData = allTransactions.map(txn => ({
                    "Type": typeDisplayMap[txn.type] || txn.type,
                    "Date": formatDateForDisplay(txn.date),
                    "Amount": txn.amount,
                    "User":txt.userName
                }));
                
                const worksheet = XLSX.utils.json_to_sheet(exportData);
                const workbook = XLSX.utils.book_new();
                XLSX.utils.book_append_sheet(workbook, worksheet, "Transactions");
                
                XLSX.writeFile(workbook, "Transactions.xlsx");
            });
            
            // Mobile sidebar toggle
            const menuToggle = document.getElementById('menu-toggle');
            const sidebar = document.querySelector('.sidebar');
            
            if (menuToggle && sidebar) {
                menuToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('active');
                });
            }
            
            // Close sidebar when clicking outside on mobile
            document.addEventListener('click', function(e) {
                if (window.innerWidth <= 992 && 
                    sidebar && 
                    sidebar.classList.contains('active') && 
                    !sidebar.contains(e.target) && 
                    e.target !== menuToggle) {
                    sidebar.classList.remove('active');
                }
            });
            
            // Adjust layout on window resize
            window.addEventListener('resize', function() {
                if (window.innerWidth > 992 && sidebar) {
                    sidebar.classList.remove('active');
                }
            });
        });
    </script>
</body>
</html>