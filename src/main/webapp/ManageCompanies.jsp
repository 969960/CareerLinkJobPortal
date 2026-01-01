<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, com.company.model.C_User" %>
<%
if (session == null || session.getAttribute("username") == null) {
    response.sendRedirect("index.jsp?logout=1"); // redirect to login
    return;
}
%>

<%
    // Retrieve the list of companies from request attribute
    List<C_User> companyList = (List<C_User>) request.getAttribute("companyList");
    if (companyList == null) {
        companyList = new ArrayList<>(); // prevent null pointer
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Companies</title>
    <link rel="stylesheet" href="css/admin.css">
    <style>
        /* Main content adjustments */
        .main-content {
            margin-left: 250px;  /* space from sidebar */
            padding: 20px;
            padding-top: 50px;
            margin-top: 50px;
        }

        /* Table styling with clear dividers */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 10px;
            text-align: left;
            border: 1px solid #ddd; /* add divider lines through all columns */
        }

        th {
            background: #3498DB;
            color: #fff;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        /* Button styling */
        .btn-delete {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            color: #fff;
            text-decoration: none;
            background-color: #E74C3C;
        }

        .btn-delete:hover {
            opacity: 0.8;
        }
    </style>
</head>
<body>

<jsp:include page="AdminHeader.jsp" />
<jsp:include page="AdminSidebar.jsp" />

<div class="main-content">
    <h1>Manage Companies</h1>

    <table>
        <thead>
            <tr>
                <th>Company Name</th>
                <th>Email</th>
                <th>Contact</th>
                <th>Address</th>
                <th>Cutoff</th>
                <th>ACutoff</th>
                <th>Last Date</th>
                <th>Username</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (!companyList.isEmpty()) {
                    for (C_User c : companyList) {
            %>
            <tr>
                <td><%= c.getName() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getContact() %></td>
                <td><%= c.getAddress() %></td>
                <td><%= c.getCutOff() %></td>
                <td><%= c.getACutOff() %></td>
                <td><%= c.getLastDate() %></td>
                <td><%= c.getUsername() %></td>
                <td>
                    <a href="deleteCompany?username=<%= c.getUsername() %>" class="btn-delete"
                       onclick="return confirm('Are you sure you want to delete this company?');">Delete</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="9" style="text-align:center;">No companies found</td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<jsp:include page="SmallFooter.jsp" />

</body>
</html>
