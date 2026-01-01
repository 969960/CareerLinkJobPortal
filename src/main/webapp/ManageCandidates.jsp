<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List, com.employee.dao.registrationDAO, com.employee.model.user"%>

<%
    // Check admin session
    if(session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    List<user> userList = registrationDAO.listAllUsers();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Candidates</title>
    <link rel="stylesheet" href="css/admin.css">
    <style>
        .main-content {
            margin-left: 240px; /* if sidebar exists */
            padding: 60px 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #3498DB;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .delete-btn {
            background-color: #E74C3C;
            color: white;
            border: none;
            padding: 6px 12px;
            cursor: pointer;
            border-radius: 4px;
        }
        .delete-btn:hover {
            background-color: #C0392B;
        }
    </style>
    <script>
        function confirmDelete(username) {
            if(confirm("Are you sure you want to delete this candidate?")) {
                window.location.href = "deleteUser?username=" + username;
            }
        }
    </script>
</head>
<body>

<jsp:include page="AdminHeader.jsp" />
<jsp:include page="AdminSidebar.jsp" />

<div class="main-content">
    <h1>All Candidates details</h1>
    
    <table>
        <thead>
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Category</th>
                <th>Username</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                for(user u : userList) {
            %>
            <tr>
                <td><%= u.getName() %></td>
                <td><%= u.getEmail() %></td>
                <td><%= u.getPhone() %></td>
                <td><%= u.getCategory() %></td>
                <td><%= u.getUsername() %></td>
                <td>
                    <button class="delete-btn" onclick="confirmDelete('<%= u.getUsername() %>')">Delete</button>
 					<button class="delete-btn" 
           					 style="background-color:#3498DB; margin-left:5px;" 
         				     onclick="window.location.href='CandidateResume.jsp?username=<%= u.getUsername() %>';">
      			  View Resume
 					   </button>      
       		  </td>
                
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

<jsp:include page="SmallFooter.jsp" />
</body>
</html>
