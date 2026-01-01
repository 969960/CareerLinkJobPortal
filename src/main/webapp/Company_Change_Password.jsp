<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession"%>
<%
    // ✅ Check login
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0b4f8a, #1e90ff);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
    }

    .container {
        background: #ffffff;
        width: 420px;
        padding: 35px 40px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        color: #0b4f8a;
        margin-bottom: 25px;
        letter-spacing: 0.5px;
    }

    .form-row {
        margin-bottom: 18px;
    }

    label {
        display: block;
        font-weight: 500;
        color: #333;
        margin-bottom: 6px;
    }

    input[type="password"], input[type="text"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        transition: all 0.3s ease;
        font-size: 14px;
    }

    input[type="password"]:focus {
        border-color: #1e90ff;
        box-shadow: 0 0 5px rgba(30,144,255,0.3);
        outline: none;
    }

    .username-display {
        background: #f3f6fb;
        padding: 10px;
        border-radius: 6px;
        font-weight: 600;
        color: #0b4f8a;
        font-size: 15px;
        text-align: center;
        border: 1px solid #d6e0f0;
    }

    button {
        width: 100%;
        background: linear-gradient(135deg, #0b4f8a, #1e90ff);
        color: #fff;
        font-weight: 600;
        padding: 12px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    button:hover {
        background: linear-gradient(135deg, #0a3f6d, #0073e6);
        transform: scale(1.03);
    }

    .message {
        text-align: center;
        font-weight: 500;
        margin-bottom: 15px;
        padding: 10px;
        border-radius: 6px;
        animation: fadeIn 0.5s ease-in-out;
    }

    .success {
        background: #e8f9ee;
        color: #0a7a2f;
        border: 1px solid #b2e0c2;
    }

    .error {
        background: #ffe9e9;
        color: #c62828;
        border: 1px solid #f5b5b5;
    }

    .back-link {
        display: block;
        text-align: center;
        margin-top: 15px;
        font-size: 14px;
        color: #0b4f8a;
        text-decoration: none;
        transition: 0.3s;
    }

    .back-link:hover {
        text-decoration: underline;
    }

</style>
</head>
<body>

<div class="container">
    <h2>Change Password</h2>

    <% String msg = request.getParameter("msg");
       if (msg != null && !msg.trim().isEmpty()) { %>
        <div class="message <%= msg.contains("success") ? "success" : "error" %>">
            <%= msg.contains("success") ? "✅ Password changed successfully!" : msg %>
        </div>
    <% } %>

    <form action="changeCompanyPassword" method="post">
        <div class="form-row">
            <label>Username:</label>
            <div class="username-display"><%= username %></div>
            <input type="hidden" name="username" value="<%= username %>">
        </div>

        <div class="form-row">
            <label>Old Password:</label>
            <input type="password" name="oldPassword" placeholder="Enter your current password" required>
        </div>

        <div class="form-row">
            <label>New Password:</label>
            <input type="password" name="newPassword" placeholder="Enter your new password" required>
        </div>

        <div class="form-row">
            <label>Confirm Password:</label>
            <input type="password" name="confirmPassword" placeholder="Re-enter your new password" required>
        </div>

        <button type="submit">Update Password</button>
        <button href="Employee_Home_Page.jsp" > Back </button>
    </form>

    <a href="Employee_Home_Page.jsp" class="back-link">⬅ Back to Dashboard</a>
</div>

</body>
</html>
