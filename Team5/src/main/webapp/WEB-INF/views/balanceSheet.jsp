<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.pft.model.BalanceSheet" %>
<%@ page import="java.util.Map.Entry" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Balance Sheet</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .balance-sheet {
            width: 60%; margin: 0 auto; border: 1px solid #ddd;
            padding: 20px; border-radius: 8px;
        }
        h1, h2 { text-align: center; }
        h2, .total, .equity { font-weight: bold; color: #333; }
        h2 { background-color: #f5f5f5; padding: 8px; border-radius: 4px; }
        .highlight { background-color: #f8f8f8; font-weight: bold; color: #007bff; }
        .item-list { margin-top: 15px; }
        .item { margin: 8px 0; }
        .label { font-weight: bold; }
        .value { margin-left: 15px; }
        .total { margin-top: 20px; text-align: center; font-weight: bold; font-size: 18px; }
        .equity { margin-top: 30px; font-size: 20px; text-align: center; }
        hr { margin-top: 20px; }

        /* Styling for positive and negative values */
        .positive { color: green; }
        .negative { color: red; }

        /* Styling for Total Equity to be in red */
        .equity-red { color: red; }
    </style>
</head>
<body>
<div style="text-align: right; margin: 20px;">
    <form action="dashboard" method="get" style="display: inline;">
        <button type="submit" style="
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 14px;
            border-radius: 5px;
            cursor: pointer;
        ">
            Go to Dashboard
        </button>
    </form>
</div>

<div class="balance-sheet">
    <h1>Balance Sheet</h1>

    <!-- Assets Section -->
    <h2 class="highlight">Assets</h2>
    <div class="item-list">
        <!-- Savings Section -->
        <h3>Cash & Cash Equivalents</h3>
        <div class="item-list">
            <%
                BalanceSheet sheet = (BalanceSheet) request.getAttribute("balanceSheet");
                double totalSavings = 0;
                if (sheet != null && sheet.getAccountBalances() != null) {
                    for (Map.Entry<String, Double> entry : sheet.getAccountBalances().entrySet()) {
                        totalSavings += entry.getValue();
            %>
            <div class="item">
                <span class="label"><%= entry.getKey() %>:</span>
                <span class="value <%= entry.getValue() < 0 ? "negative" : "positive" %>">
                    ₹ <%= String.format("%,.2f", entry.getValue()) %>
                </span>
            </div>
            <%
                    }
                } else {
            %>
            <div class="item">No account balances available.</div>
            <%
                }
            %>
        </div>
        <div class="total">
            Total Cash = ₹ <%= String.format("%,.2f", totalSavings) %>
        </div>
        <!-- Lending Section -->
        <h3>Loan Receivables</h3>
        <div class="item-list">
            <%
                double totalLending = 0;
                if (sheet != null && sheet.getLendingData() != null) {
                    for (Map.Entry<String, Double> entry : sheet.getLendingData().entrySet()) {
                        totalLending += entry.getValue();
            %>
            <div class="item">
                <span class="label"><%= entry.getKey() %>:</span>
                <span class="value <%= entry.getValue() < 0 ? "negative" : "positive" %>">
                    ₹ <%= String.format("%,.2f", entry.getValue()) %>
                </span>
            </div>
            <%
                    }
                } else {
            %>
            <div class="item">No lending data available.</div>
            <%
                }
            %>
        </div>
        <div class="total">
            Total Loan Receivables = ₹ <%= String.format("%,.2f", totalLending) %>
        </div>
<h2>Current Assets </h2>
<h3>Properties</h3>
<div class="item-list">
    <%
        double totalAssetValue = 0;
        if (sheet != null && sheet.getAssets() != null && !sheet.getAssets().isEmpty()) {
            for (com.pft.model.Asset asset : sheet.getAssets()) {
                totalAssetValue += asset.getValue();
    %>
    <div class="item">
        <span class="label"><%= asset.getName() %>:</span>
        <span class="value <%= asset.getValue() < 0 ? "negative" : "positive" %>">
            ₹ <%= String.format("%,.2f", asset.getValue()) %>
        </span>
       
    </div>
    <%
            }
        } else {
    %>
    <div class="item">No other assets found.</div>
    <%
        }
    %>
</div>
<div class="total">
   Total Current Assets= ₹ <%= String.format("%,.2f", totalAssetValue) %>
</div>
<!-- Investments Section -->
<h2>Non Current Assets </h2>
<h3>Investments</h3>

<div class="item-list">
    <%
        double totalInvestmentsValue = 0;
        if (sheet != null && sheet.getInvestments() != null) {
            for (com.pft.model.Investment investment : sheet.getInvestments()) {
                totalInvestmentsValue += investment.getCurrentValue();
    %>
    <div class="item">
        <span class="label"><%= investment.getName() %>:</span>
        <span class="value <%= investment.getCurrentValue() < 0 ? "negative" : "positive" %>">
            ₹ <%= String.format("%,.2f", investment.getCurrentValue()) %>
        </span>
        
    </div>
    <%
            }
        } else {
    %>
    <div class="item">No investment data available.</div>
    <%
        }
    %>
</div>
<div class="total">
    Total Investments = ₹ <%= String.format("%,.2f", totalInvestmentsValue) %>
</div>

        



        <!-- Total Assets -->
        <div class="total highlight">
            Total Assets = ₹ <%= String.format("%,.2f", totalSavings + totalLending + totalAssetValue + totalInvestmentsValue) %>
        </div>
    </div>

    <hr>

    <!-- Liabilities Section -->
    <h2 class="highlight">Liabilities</h2>
    <div class="item-list">
        <!-- Loans Section -->
        <h3>Loan Payables</h3>
        <div class="item-list">
            <%
                double totalLoans = 0;
                if (sheet != null && sheet.getBankLoans() != null) {
                    for (Map.Entry<String, Double> entry : sheet.getBankLoans().entrySet()) {
                        totalLoans += entry.getValue();
            %>
            <div class="item">
                <span class="label"><%= entry.getKey() %>:</span>
                <span class="value <%= entry.getValue() < 0 ? "negative" : "positive" %>">
                    ₹ <%= String.format("%,.2f", entry.getValue()) %>
                </span>
            </div>
            <%
                    }
                } else {
            %>
            <div class="item">No loan data available.</div>
            <%
                }
            %>
        </div>
        <div class="total">
            Total Loan Payables = ₹ <%= String.format("%,.2f", totalLoans) %>
        </div>

        <!-- Borrowings Section -->
        <h3>Borrowings</h3>
        <div class="item-list">
            <%
                double totalBorrowings = 0;
                if (sheet != null && sheet.getBorrowings() != null) {
                    for (Map.Entry<String, Double> entry : sheet.getBorrowings().entrySet()) {
                        totalBorrowings += entry.getValue();
            %>
            <div class="item">
                <span class="label"><%= entry.getKey() %>:</span>
                <span class="value <%= entry.getValue() < 0 ? "negative" : "positive" %>">
                    ₹ <%= String.format("%,.2f", entry.getValue()) %>
                </span>
            </div>
            <%
                    }
                } else {
            %>
            <div class="item">No borrowing data available.</div>
            <%
                }
            %>
        </div>
        <div class="total">
            Total Borrowings = ₹ <%= String.format("%,.2f", totalBorrowings) %>
        </div>

        <!-- Total Liabilities -->
        <div class="total highlight">
            Total Liabilities = ₹ <%= String.format("%,.2f", totalLoans + totalBorrowings) %>
        </div>
    </div>

    <hr>

    <!-- Equity Section -->
    <h2 class="highlight">Equity</h2>
    <div class="equity equity-red">
        <%
            double totalAssets = totalSavings + totalLending + totalAssetValue+ totalInvestmentsValue;
            double totalLiabilities = totalLoans + totalBorrowings;
            double equity = totalAssets - totalLiabilities;
        %>
        Total Equity = ₹ <%= String.format("%,.2f", equity) %>
    </div>

</div>

</body>
</html>
