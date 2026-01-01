<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.company.model.C_User" %>
<%
if (session == null || session.getAttribute("username") == null) {
    response.sendRedirect("index.jsp?logout=1"); // redirect to login
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Manage Companies</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
body {
 font-family: Arial, sans-serif;
 background: #f4f4f4;
  }
.container {
 max-width: 1000px;
 margin: 40px auto; 
 background: #fff;
  padding: 20px;
   border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
  .container  h1 {
    color: #0b4f8a;
    text-align: center;
    margin-bottom: 25px;
}
h2 {
 text-align:center;
  color:#0b4f8a;
  margin-bottom:20px;
  }
table {
 width: 100%;
 border-collapse: collapse; 

}
th, td {
 padding: 12px;
 border: 1px solid #ccc;
 text-align: left; 
}
th {
 background: #0b4f8a;
 color: #fff;
 }
a.delete-btn { color: #fff;
 background: #d9534f;
 padding: 6px 12px;
 border-radius: 4px;
 text-decoration: none;
 }
a.delete-btn:hover { 
opacity: 0.8; 
}
.message {
 margin: 10px 0; 
padding: 10px;
 border-radius: 5px; 
}
.success {
 background: #d4edda;
 color: #155724; 
}
.error {
 background: #f8d7da;
 color: #721c24; 
}
</style>
</head>
<body>

<div class="container">
    <h1> All Companies Details </h1>

    <% 
        String msg = request.getParameter("msg");
        if ("deleted".equals(msg)) { %>
            <div class="message success">Company deleted successfully!</div>
    <% } else if ("failed".equals(msg)) { %>
            <div class="message error">Failed to delete company!</div>
    <% } %>

    <table>
        <tr>
            <th>Name</th>
            <th>Address</th>
            <th>Post</th>
            <th>Criteria</th>
            <th>Username</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Educational Cutoff</th>
            <th>Aptitude Cutoff</th>
            <th>Last Date</th>
            <th>Action</th>
        </tr>
        <%
            List<C_User> companyList = (List<C_User>) request.getAttribute("companyList");
            if (companyList != null) {
                for (C_User c : companyList) {
        %>
        <tr>
            <td><%= c.getName() %></td>
            <td><%= c.getAddress() %></td>
            <td><%= c.getPost() %></td>
            <td><%= c.getCriteria() %></td>
            <td><%= c.getUsername() %></td>
            <td><%= c.getEmail() %></td>
            <td><%= c.getContact() %></td>
            <td><%= c.getCutOff() %></td>
            <td><%= c.getACutOff() %></td>
            <td><%= c.getLastDate() %></td>
            <td>
                <a class="delete-btn" href="AdminManageCompany?action=delete&username=<%=c.getUsername()%>" onclick="return confirm('Are you sure you want to delete this company?');">
                    <i class="fas fa-trash"></i> Delete
                </a>
            </td>
        </tr>
        <%      }
            } %>
    </table>
</div>

</body>
</html>
