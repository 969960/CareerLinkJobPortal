<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.employee.dao.DBConnection"%>



<%
    // Get logged-in company name from session
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("Login.jsp"); // Redirect if not logged in
        return;
    }
   
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String name="";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT CName FROM Com WHERE CUsername=?")) {

        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("CName");
           
        }

    } catch(Exception e) { e.printStackTrace(); }

    
   
  
    
    
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exam Creation | CareerLink</title>
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: #f3f4f6;
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center; /* center horizontally */
    align-items: center;     /* center vertically */
}

/* Form container */
form {
    background: #fff;
    padding: 20px 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    max-width: 400px;
    width: 100%;
}

/* Heading */
h2 {
    color: #0b4f8a;
    margin-bottom: 15px;
    text-align: center;
}

/* Labels */
form label {
    display: block;
    margin: 8px 0 4px;
    font-weight: 500;
    font-size: 14px;
}

/* Input fields */
form input[type="text"] {
    padding: 6px 10px;
    width: 100%;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
    font-size: 13px;
    transition: all 0.3s ease;
}

/* Focus effect */
form input[type="text"]:focus {
    border-color: #0b4f8a;
    box-shadow: 0 0 5px rgba(11,79,138,0.3);
    outline: none;
}

/* Submit button */
form input[type="submit"] {
    margin-top: 12px;
    background-color: #0b4f8a;
    color: #fff;
    border: none;
    padding: 8px 16px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 500;
    font-size: 14px;
    width: 100%;
    transition: all 0.3s ease;
}

form input[type="submit"]:hover {
    background-color: #2563eb;
    transform: scale(1.03);
}

/* Optional: make form scrollable if viewport is too small */
@media (max-height: 500px) {
    body {
        align-items: flex-start;
        padding-top: 20px;
    }
}
</style>
</head>
<body>

<form action="InsertExamCreation" method="post">
    <h2>Exam Creation</h2>

  	 <label for="JobID">Job ID:</label>
	<input type="text" id="JobID" name="JobID" value="<%= name %>" readonly
       style="background:#f3f6fb; border:1px solid #ccc; font-weight:500; text-align:center;">


    <label for="Post">Post:</label>
    <input type="text" id="Post" name="Post" placeholder="Enter Post Name" required>

    <label for="ExamID">Exam ID:</label>
    <input type="text" id="ExamID" name="ExamID" placeholder="Enter Exam ID" required>

    <label for="ExamName">Exam Name:</label>
    <input type="text" id="ExamName" name="ExamName" placeholder="Enter Exam Name" required>

    <label for="Cutoff">Cutoff:</label>
    <input type="text" id="Cutoff" name="Cutoff" placeholder="Enter Cutoff" required>

    <input type="submit" value="Add Exam">
</form>

</body>
</html>
