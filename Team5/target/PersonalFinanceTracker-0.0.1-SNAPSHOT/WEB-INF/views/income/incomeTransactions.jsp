<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="com.pft.model.IncomeTransaction"%>
<%@ page import="com.pft.model.Category"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Income Transactions</title>
    <!-- Font Awesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" integrity="sha512-..." crossorigin="anonymous" referrerpolicy="no-referrer" />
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

        .filter-section input[type="date"],
        .filter-section select {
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

        .transaction-table th,
        .transaction-table td {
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
    </style>
</head>
<body>
<div class="container">
    <h1>Income Transactions</h1>

    <div class="filter-container">
        <form action="incomeTransactions" method="POST" class="filter-section">
            <label for="filter-date">Select a Date:</label>
            <input type="date" id="filter-date" name="filterDate" value="${filterDate}" />
            <select name="singleDateFilter">
                <option value="day" selected>Day</option>
                <option value="month">Month</option>
                <option value="year">Year</option>
            </select>
            <select name="singleDateCategory">
                <option value="">Select category</option>
                <%
                    Map<Integer,String> categoryMap = (Map<Integer,String>) request.getAttribute("categoryMap");
                    for(int i : categoryMap.keySet()){
                %>
                    <option value="<%= i %>"><%= categoryMap.get(i) %></option>
                <%
                    }
                %>
            </select>
            <button type="submit" name="filterType" value="singleDate"><i class="fa-solid fa-filter"></i> Filter</button>
        </form>

        <form action="incomeTransactionsRange" method="POST" class="filter-section">
            <label for="start-date">From:</label>
            <input type="date" id="start-date" name="startDate" value="${startDate}" required />
            <label for="end-date">To:</label>
            <input type="date" id="end-date" name="endDate" value="${endDate}" required />
            <select name="rangeDateCategory">
                <option value="">Select category</option>
                <%
                    for(int i : categoryMap.keySet()){
                %>
                    <option value="<%= i %>"><%= categoryMap.get(i) %></option>
                <%
                    }
                %>
            </select>
            <button type="submit" name="filterType" value="dateRange"><i class="fa-solid fa-filter"></i> Filter</button>
        </form>
    </div>

    <table class="transaction-table">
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
        <tbody>
            <%
                List<IncomeTransaction> transactions = (List<IncomeTransaction>) request.getAttribute("transactions");
                SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");

                if (transactions != null && !transactions.isEmpty()) {
                    for (IncomeTransaction transaction : transactions) {
            %>
            <tr>
                <td><%= transaction.getType() %></td>
                <td><%= transaction.getDescription() %></td>
                <td><%= categoryMap.get(transaction.getCategoryId()) %></td>
                <td><%= transaction.getFrequency() %></td>
                <td><%= dateFormat.format(transaction.getDate()) %></td>
                <td>₹<%= transaction.getAmount() %></td>
                <td class="action-buttons">
                    <button class="edit-btn" onclick='editTransaction({
                        id: "<%= transaction.getId() %>",
                        userId: "<%= transaction.getUserId() %>",
                        categoryId: "<%= transaction.getCategoryId() %>",
                        amount: "<%= transaction.getAmount() %>",
                        type: "<%= transaction.getType() %>",
                        date: "<%= transaction.getDate() %>",
                        frequency: "<%= transaction.getFrequency() %>",
                        description: "<%= transaction.getDescription() %>"
                    })'><i class="fa-solid fa-pen-to-square"></i></button>

                    <button class="delete-btn" onclick='deleteTransaction({
                        id: "<%= transaction.getId() %>",
                        type: "<%= transaction.getType() %>"
                    })'><i class="fa-solid fa-trash"></i></button>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="7">No transactions found</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

<script>
    function editTransaction(transaction) {
        fetch('editInc', {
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
                throw new Error('Failed to send transaction');
            }
        })
        .then(data => {
            window.location.href = 'editIncomePage';
        })
        .catch(error => {
            console.error('Error:', error);
        });
    }

    function deleteTransaction(transaction) {
        fetch('deleteInc', {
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
                throw new Error('Failed to send transaction');
            }
        })
        .then(data => {
            window.location.href = 'incomeTransactions';
        })
        .catch(error => {
            console.error('Error:', error);
        });
    }
</script>

</body>
</html>
