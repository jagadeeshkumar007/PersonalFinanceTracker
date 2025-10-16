<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.Category" %>
<%@ page import="com.pft.model.Income" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>New Income</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #eef1f5;
            margin: 0;
            padding: 40px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        form {
            background-color: #ffffff;
            max-width: 600px;
            margin: 0 auto;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333333;
        }

        select,
        input[type="text"],
        input[type="date"] {
            width: 100%;
            padding: 12px 14px;
            font-size: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        select:focus,
        input:focus {
            border-color: #3498db;
            outline: none;
        }

        #recurring-fields {
            padding: 20px;
            background-color: #f8f9fa;
            border: 1px solid #dcdcdc;
            border-radius: 6px;
            margin-top: 15px;
        }

        input[type="submit"] {
            background-color: #3498db;
            color: #ffffff;
            border: none;
            padding: 14px;
            font-size: 16px;
            border-radius: 6px;
            width: 100%;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        /* Table Styling */
        table {
            width: 100%;
            margin-top: 40px;
            border-collapse: collapse;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #3498db;
            color: white;
            font-size: 16px;
        }

        td {
            background-color: #f9f9f9;
            color: #333;
        }

        tr:nth-child(even) td {
            background-color: #f2f2f2;
        }

        tr:hover td {
            background-color: #e6f7ff;
            cursor: pointer;
        }

        .no-records {
            text-align: center;
            font-style: italic;
            color: #999;
        }
    </style>
</head>
<body>
<h2>Add Income</h2>
<form action="${pageContext.request.contextPath}/dashboard/income/save" method="post">

    <div class="form-group">
        <label for="typeSelect">Type</label>
        <select name="type" id="typeSelect">
            <option value="REGULAR">Regular</option>
            <option value="RECURRING">Recurring</option>
        </select>
    </div>

    <div class="form-group">
        <label for="category">Category</label>
        <select name="categoryId" id="category">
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

    <div class="form-group">
        <label for="amount">Amount</label>
        <input type="text" name="amount" id="amount" />
    </div>

    <div class="form-group">
        <label for="date">Date</label>
        <input type="date" name="date" id="date" />
    </div>

    <div class="form-group">
        <label for="description">Description</label>
        <input type="text" name="description" id="description" />
    </div>

    <div id="recurring-fields" style="display: none;">
        <div class="form-group">
            <label for="frequency">Frequency</label>
            <select name="frequency" id="frequency">
                <option value="DAIL">Daily</option>
                <option value="WKLY">Weekly</option>
                <option value="MNTH">Monthly</option>
            </select>
        </div>

        <div class="form-group">
            <label for="startDate">Start Date</label>
            <input type="date" name="startDate" id="startDate" />
        </div>

        <div class="form-group">
            <label for="endDate">End Date</label>
            <input type="date" name="endDate" id="endDate" />
        </div>
    </div>

    <input type="submit" value="Submit" />
</form>

<!-- Income Transactions Table -->
<h2>Income Transactions</h2>
<table>
    <thead>
        <tr>
            <th>Category</th>
            <th>Amount</th>
            <th>Date</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        <%
            List<Income> incomes = (List<Income>) request.getAttribute("incomes");
            if (incomes != null && !incomes.isEmpty()) {
                for (Income income : incomes) {
        %>
            <tr>
                <td><%= income.getCategoryId() %></td>
                <td><%= income.getAmount() %></td>
                <td><%= income.getDate() %></td>
                <td><%= income.getDescription() %></td>
            </tr>
        <%
            }
        } else {
        %>
            <tr>
                <td colspan="4" class="no-records">No income transactions found</td>
            </tr>
        <%
            }
        %>
    </tbody>
</table>

<script>
    document.getElementById("typeSelect").addEventListener("change", function () {
        document.getElementById("recurring-fields").style.display = this.value === "RECURRING" ? "block" : "none";
    });
</script>
</body>
</html>
