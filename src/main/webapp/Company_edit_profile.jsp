<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.employee.dao.DBConnection"%>

<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");

    String name="", address="", post="", criteria="", email="", contact="", cutoff="", acutoff="", lastDate="";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT * FROM Com WHERE CUsername=?")) {

        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("CName");
            address = rs.getString("CAddress");
            post = rs.getString("CPost");
            criteria = rs.getString("CCriteria");
            email = rs.getString("CEmail");
            contact = rs.getString("CContact");
            cutoff = rs.getString("CCutoff");
            acutoff = rs.getString("ACutoff");
            lastDate = rs.getString("LastDate");
        }

    } catch(Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Company Profile</title>
<style>
body { font-family:'Poppins',sans-serif; background:#f3f4f6; margin:0; }
.container { max-width:700px; margin:40px auto; padding:30px; background:#fff; border-radius:10px; box-shadow:0 4px 10px rgba(0,0,0,0.15);}
h2 { text-align:center; color:#0b4f8a; margin-bottom:25px;}
form { display:flex; flex-direction:column;}
label { margin-top:12px; font-weight:600;}
input, textarea { padding:10px; margin-top:6px; border-radius:6px; border:1px solid #ccc;}
input:focus, textarea:focus { border-color:#0b4f8a; outline:none;}
button { margin-top:25px; padding:12px; background-color:#0b4f8a; color:#fff; border:none; border-radius:6px; cursor:pointer;}
button:hover { background-color:#3b82f6;}
.success { color:green; text-align:center; margin-bottom:15px;}
.error { color:red; text-align:center; margin-bottom:15px;}
</style>
</head>
<body>

<div class="container">
<h2>Edit Company Profile</h2>

<% if("1".equals(request.getParameter("success"))){ %>
    <div class="success">✅ Profile updated successfully!</div>
<% } else if("0".equals(request.getParameter("success"))){ %>
    <div class="error">❌ Profile update failed!</div>
<% } %>

<form action="<%=request.getContextPath()%>/updateCompany" method="post">
    <input type="hidden" name="action" value="update">

    <label>Company Name</label>
    <input type="text" name="CName" value="<%=name%>" required>

    <label>Address</label>
    <textarea name="CAddress" rows="3" required><%=address%></textarea>

    <label>Post</label>
    <input type="text" name="CPost" value="<%=post%>" required>

    <label>Criteria</label>
    <input type="text" name="CCriteria" value="<%=criteria%>">

    <label>Email</label>
    <input type="email" name="CEmail" value="<%=email%>" required>

    <label>Contact</label>
    <input type="text" name="CContact" value="<%=contact%>" required>

    <label>Cutoff</label>
    <input type="text" name="CCutoff" value="<%=cutoff%>">

    <label>Additional Cutoff</label>
    <input type="text" name="ACutoff" value="<%=acutoff%>">

    <label>Last Date</label>
    <input type="date" name="LastDate" value="<%=lastDate%>">

    <button type="submit">Update Profile</button>
            <button  href="#"> Back To Profile </button>
    
</form>
</div>

</body>
</html>
