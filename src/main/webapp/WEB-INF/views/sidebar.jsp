<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<%@ page import="com.pft.model.User"%>

<!-- sidebar.jsp - Include this file in all pages -->
<div class="sidebar">
    <div class="sidebar-header">
       <!--  <img src="http://localhost:8080/PersonalFinanceTracker/images/logo.png" alt="Personal Finance Tracker" class="logo-img">
 -->
 		<h3>Personal Finance Tracker</h3>
        <div class="user-info"><center>
        <%
        User user= (User)session.getAttribute("user");
        %>
            <!-- <img src="${pageContext.request.contextPath}/assets/images/profile-placeholder.png" alt="Profile" class="profile-img"> -->
            <span>Welcome! <strong><%= user != null ? user.getName() : "User"%></strong></span>
            </center>
        </div>
    </div>
    
    <nav class="sidebar-nav">
        <ul>
            <li class="${activePage == 'dashboard' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/dashboard">
                    <i class="fas fa-home"></i> Dashboard
                </a>
            </li>
            <li class="${activePage == 'income' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/income">
                    <i class="fas fa-wallet"></i> Income
                </a>
            </li>
            <li class="${activePage == 'expenses' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/expense">
                    <i class="fas fa-shopping-cart"></i> Expenses
                </a>
            </li>
            <li class="${activePage == 'budget' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/budgets">
                    <i class="fas fa-chart-pie"></i> Budget
                </a>
            </li>
            <li class="${activePage == 'transactions' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/transaction/transactions">
                    <i class="fas fa-exchange-alt"></i> Transactions
                </a>
            </li>
            <li class="${activePage == 'savings' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/savings/addGoal">
                    <i class="fas fa-piggy-bank"></i> Savings
                </a>
            </li>
            <li class="${activePage == 'assets' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/asset">
                    <i class="fas fa-landmark"></i> Assets
                </a>
            </li>
            <li class="${activePage == 'investments' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/investments">
                    <i class="fas fa-chart-line"></i> Investments
                </a>
            </li>
           <!--  <li class="${activePage == 'goals' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/goals">
                    <i class="fas fa-bullseye"></i> Goals
                </a>
            </li>  -->
            <li class="${activePage == 'bankAccounts' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/bankAccounts">
                    <i class="fas fa-user-circle"></i> Bank Account
                </a>
            </li>
            <li class="${activePage == 'loans' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/loans">
                    <i class="fas fa-credit-card"></i> Loans
                </a>
            </li>
            <li class="${activePage == 'lendings' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/lending/lendings">
                    <i class="fas fa-hand-holding-usd"></i> Lendings
                </a>
            </li>
            <li class="${activePage == 'borrow' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/borrow">
                    <i class="fas fa-hand-holding"></i> Borrowings
                </a>
            </li>
            <li class="${activePage == 'balanceSheet' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/BalanceSheet">
                    <i class="fas fa-file-invoice-dollar"></i> BalanceSheet
                </a>
            </li>
            <li class="${activePage == 'relatonships' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/relationships">
                    <i class="fas fa-users"></i> Relationships
                </a>
            </li>
            <li class="${activePage == 'profile' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/user/profile">
                    <i class="fas fa-user"></i> Profile
                </a>
            </li>
        </ul>
    </nav>
    
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/logout">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</div>

<style>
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
    .logo-img {
    width: 150px;
    height: 50;
    margin: 0 auto;
    display: block;
    margin-bottom: 10px;
    transform: scale(1.5); /* Zoom in */
    transform-origin: center; /* Keep it centered */
</style>