<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.company_exam.model.Exam"%>
<%
    Exam e = (Exam) request.getAttribute("exam");
    if (e == null) {
        response.sendRedirect("Company_ExamCreation.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Exam</title>
</head>
<body>
<h2>Edit Exam for <%= e.getPost() %></h2>
<form action="updateExam" method="post">
    Job ID: <input type="text" name="JobID" value="<%= e.getJobID() %>" required><br>
    Post: <input type="text" name="Post" value="<%= e.getPost() %>" readonly><br>
    Exam ID: <input type="text" name="ExamID" value="<%= e.getExamID() %>" required><br>
    Exam Name: <input type="text" name="ExamName" value="<%= e.getExamName() %>" required><br>
    Cutoff: <input type="text" name="Cutoff" value="<%= e.getCutoff() %>" required><br>
    <button type="submit">Update Exam</button>
</form>
</body>
</html>
