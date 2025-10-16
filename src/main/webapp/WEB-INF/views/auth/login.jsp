
<%@ page language="java"  contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Login - Personal Finance Dashboard</title>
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
      display: flex;
      justify-content: center;
      align-items: center;
      height: 80vh;
      padding: 3px;
    }

    .login-form {
      background: white;
      padding: 2rem;
      border-radius: 10px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
      width: 400px;
      text-align: center;
    }

    .login-form h2 {
      color: #2c3e50;
      margin-bottom: 1.5rem;
    }

    .form-group {
      margin-bottom: 1rem;
      text-align: left;
    }

    .form-group label {
      display: block;
      font-weight: bold;
      margin-bottom: 0.5rem;
    }

    .form-group input {
      width: 93%;
      padding: 0.75rem;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 1rem;
    }

    .form-group input:focus {
      outline: none;
      border-color: #3498db;
    }

    .form-group button {
      width: 100%;
      padding: 10px;
      font-size: 1rem;
      border: none;
      background-color: #3498db;
      color: white;
      border-radius: 5px;
      cursor: pointer;
    }

    .form-group button:hover {
      background-color: #2980b9;
    }

    .form-footer {
      margin-top: 1.5rem;
      font-size: 0.9rem;
    }

    .form-footer a {
      color: #3498db;
      text-decoration: none;
    }

    .form-footer a:hover {
      text-decoration: underline;
    }

    .error-message {
      color: red;
      font-size: 0.9rem;
      margin-top: 1rem;
    }

    /* FAQ Section Styling */
    .faq-section {
      background-color: #ffffff;
      padding: 2rem;
      margin-top: 2rem;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
      border-radius: 10px;
      width: 80%;
      max-width: 900px;
      margin-top: 3rem;
    }

    .faq-section h3 {
      color: #2c3e50;
      margin-bottom: 1rem;
      text-align: center;
    }

    .faq-item {
      margin-bottom: 1.5rem;
      border-bottom: 1px solid #eee;
      padding-bottom: 1rem;
    }

    .faq-item:last-child {
      border-bottom: none;
    }

    .faq-item h4 {
      color: #3498db;
      font-weight: bold;
      cursor: pointer;
      transition: color 0.3s ease;
    }

    .faq-item h4:hover {
      color: #2980b9;
    }

    .faq-item p {
      font-size: 0.95rem;
      color: #333;
      margin-top: 0.5rem;
      display: none;
      transition: max-height 0.3s ease, opacity 0.3s ease;
      max-height: 0;
      opacity: 0;
      padding-left: 1rem;
      padding-right: 1rem;
    }

    .faq-item.active p {
      display: block;
      max-height: 200px;
      opacity: 1;
    }

    /* Arrow icon for expanding/collapsing */
    .faq-item h4::after {
      content: " ▼";
      font-size: 0.9rem;
      padding-left: 0.5rem;
      transition: transform 0.3s ease;
    }

    .faq-item.active h4::after {
      transform: rotate(180deg);
    }

  </style>
</head>
<body>
  <header>
    <h1>Personal Finance Dashboard</h1>
  </header>

  <div class="container">
    <div class="login-form">
      <h2>Login to Your Account</h2>
      <form method="POST" action="login">
        <div class="form-group">
          <label for="email">Email</label>
          <input type="email" name="email" id="email" required />
        </div>

        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" name="password" id="password" required />
        </div>

        <div class="form-group">
          <button type="submit">Login</button>
        </div>

        <div class="error-message">
          <p style="color:red;">${error}</p> <!-- Display error message if any -->
        </div>
      </form>

      <div class="form-footer">
        <p>Don't have an account? <a href="<%= request.getContextPath() %>/signup">Signup here</a></p>
      </div>
    </div>
  </div>

  <!-- FAQ Section -->
  <div class="container">
    <div class="faq-section">
      <h3>Frequently Asked Questions (FAQs)</h3>

      <div class="faq-item">
        <h4>1. What is the Personal Finance Tracker?</h4>
        <p>The Personal Finance Tracker helps you manage and monitor your finances by recording transactions, generating reports, and tracking expenses and income.</p>
      </div>

      <div class="faq-item">
        <h4>2. How can I upload my financial data?</h4>
        <p>You can upload your income or expense data through Excel files or manually add transactions via the dashboard.</p>
      </div>

      <div class="faq-item">
        <h4>3. Can I track multiple accounts?</h4>
        <p>Yes, you can track multiple bank accounts, credit cards, and other financial accounts separately within the app.</p>
      </div>

      <div class="faq-item">
        <h4>4. Is the Personal Finance Tracker mobile-friendly?</h4>
        <p>Yes, the tracker is responsive and works on mobile devices, allowing you to manage your finances on the go.</p>
      </div>

      <div class="faq-item">
        <h4>5. Can I set a budget for specific categories?</h4>
        <p>Yes, you can set budgets for various categories such as groceries, entertainment, and bills, helping you track your spending more effectively.</p>
      </div>

    </div>
  </div>

  <script>
    // JavaScript to toggle FAQ answers
    document.querySelectorAll('.faq-item h4').forEach(item => {
      item.addEventListener('click', () => {
        const parentItem = item.parentElement;
        parentItem.classList.toggle('active');
      });
    });
  </script>
</body>
</html>
