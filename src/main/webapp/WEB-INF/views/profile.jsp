<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.pft.model.User" %>
<%
    User user = (User) request.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<html>
<head>
    <title>My Profile</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f7fc;
            color: #333;
            margin: 0;
            padding: 0;
        }
        
        .profile-container {
            width: 400px;
            margin: 40px auto;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            border: 1px solid #e1e1e1;
        }
        
        .profile-container h2 {
            text-align: center;
            font-size: 24px;
            margin-bottom: 20px;
            color: #0288d1;
        }

        .profile-container table {
            width: 100%;
            margin-bottom: 20px;
        }

        .profile-container td {
            padding: 12px 10px;
        }

        .profile-container input[type="text"],
        .profile-container input[type="email"],
        .profile-container input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
        }

        .profile-container input[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #0288d1;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .profile-container input[type="submit"]:hover {
            background-color: #0277bd;
        }

        .password-container {
            position: relative;
            width: 100%;
        }

        .password-container input {
            padding-right: 40px;
            font-size: 16px;
        }

        .password-container .toggle-password {
            position: absolute;
            top: 50%;
            right: 15px;
            transform: translateY(-50%);
            cursor: pointer;
            color: #0288d1;
            font-size: 1.2rem;
        }

        .password-container .toggle-password:hover {
            color: #0277bd;
        }

        .profile-container td input:focus {
            border-color: #0288d1;
            outline: none;
        }

        .profile-container td input[type="text"]:disabled,
        .profile-container td input[type="email"]:disabled,
        .profile-container td input[type="password"]:disabled {
            background-color: #f0f0f0;
        }
    </style>
</head>
<body>
<div style="text-align: right; margin: 20px;">
    <form action="/PersonalFinanceTracker/dashboard" method="get" style="display: inline;">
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
    <div class="profile-container">
        <h2>Your Profile</h2>
        <form action="<%=request.getContextPath()%>/user/updateProfile" method="post">
            <table>
            <tr>
                    <td>User ID:</td>
                    <td><input type="text" name="name" value="<%= user.getId() %>" readonly></td>
                </tr>
                <tr>
                    <td>Name:</td>
                    <td><input type="text" name="name" value="<%= user.getName() %>" required></td>
                </tr>
                <tr>
                    <td>Email:</td>
                    <td><input type="email" name="email" value="<%= user.getEmail() %>" required></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td>
                        <div class="password-container">
                            <input type="password" name="password" id="pass" value="<%= user.getPassword() %>" required />
                            <i id="passw" class="fas fa-eye toggle-password" onclick="togglePasswordVisibility()" title="Show/Hide Password"></i>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Phone:</td>
                    <td><input type="text" name="phone" value="<%= user.getPhone() %>" required></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" value="Update Profile">
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>

<script>
function togglePasswordVisibility() {
    const input = document.getElementById("pass");
    const iconElem = document.getElementById("passw");
    if (input.type === "password") {
        input.type = "text";
        iconElem.classList.remove("fas fa-eye");
        iconElem.classList.add("fas fa-eye-slash");
    } else {
        input.type = "password";
        iconElem.classList.remove("fas fa-eye-slash");
        iconElem.classList.add("fas fa-eye");
    }
}
</script>

</html>
