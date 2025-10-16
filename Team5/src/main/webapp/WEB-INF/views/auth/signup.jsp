<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Signup - Personal Finance Dashboard</title>
<style>
    /* [Existing styles remain unchanged] */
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
      height: 100vh;
      padding: 2rem;
    }

    .signup-form {
      background: white;
      padding: 2rem;
      border-radius: 10px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
      width: 400px;
      text-align: center;
    }

    .signup-form h2 {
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
</style>

<script>
function validateForm() {
    var pwd = document.getElementById("password").value;
    var confirmPwd = document.getElementById("confirmPassword").value;
    var errorDiv = document.getElementById("js-error");

    if (pwd !== confirmPwd) {
        errorDiv.textContent = "Passwords do not match.";
        return false; // prevent form submission
    }

    errorDiv.textContent = ""; // Clear any previous errors
    return true;
}
</script>
</head>
<body>
<header>
<h1>Personal Finance Tracker</h1>
</header>

<div class="container">
  <div class="signup-form">
    <h2>Create Your Account</h2>
    <form method="POST" action="signup" onsubmit="return validateForm();">

      <div class="form-group">
        <label for="name">Full Name</label>
        <input type="text" name="name" id="name" required />
      </div>

      <div class="form-group">
        <label for="email">Email</label>
        <input type="email" name="email" id="email" required />
      </div>

      <div class="form-group">
        <label for="phone">Phone</label>
        <input type="text" name="phone" id="phone" required />
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" name="password" id="password" required />
      </div>

      <div class="form-group">
        <label for="confirmPassword">Confirm Password</label>
        <input type="password" id="confirmPassword" required />
      </div>

      <div class="form-group">
        <button type="submit">Signup</button>
      </div>

      <div class="error-message">
        <p style="color:red;">${error}</p> <!-- Server-side error -->
        <p id="js-error"></p> <!-- Client-side password match error -->
      </div>
    </form>

    <div class="form-footer">
      <p>Already have an account? <a href="login">Login here</a></p>
    </div>
  </div>
</div>
</body>
</html>
