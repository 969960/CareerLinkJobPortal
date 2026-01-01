<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Company Registration</title>

<!-- Include FontAwesome for footer social icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>
/* ================= Form ================= */
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #dbeafe, #bfdbfe);
    margin: 0;
    padding: 0;
}

.container {
    max-width: 650px;
    margin: 40px auto;
    background: #fff;
    border-radius: 12px;
    padding: 25px 35px;
    box-shadow: 0 6px 16px rgba(0,0,0,0.15);
    text-align: left;
}

h3 {
    text-align: center;
    color: #0b4f8a;
    margin-bottom: 20px;
}

.form-row {
    display: flex;
    align-items: center;
    margin-bottom: 10px;
    padding-left: 160px;
}

.form-row label {
    flex: 0 0 160px;
    font-weight: 500;
    color: #333;
}

.form-row input,
.form-row select,
.form-row textarea {
    width: 180px;
    padding: 5px 8px;
    border: 1px solid #bbb;
    border-radius: 5px;
    font-size: 14px;
    outline: none;
}

textarea {
    height: 60px;
    resize: none;
}

.button-row {
    text-align: center;
    margin-top: 15px;
}

button {
    padding: 8px 20px;
    margin: 5px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
}

button[type="reset"] {
    background-color: #999;
    color: white;
}

button[type="submit"] {
    background-color: #0b4f8a;
    color: white;
}

button:hover {
    opacity: 0.9;
}

</style>
<script>
window.onload = function() {
    setTimeout(function() {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => alert.style.display = 'none');
    }, 5000);                   // hides after 5 seconds
};
</script>

</head>
<body>

<!-- Include Header -->
<jsp:include page="Header.jsp"/>

<!-- ================= Company Registration Form ================= -->
<div class="container">
    <h3>Company Registration Form</h3>
    
 <c:choose>
    <c:when test="${param.register == 'exists'}">
        <div  class="alert" style="color: red; text-align: center; margin-bottom: 15px;">
            ❌ Username already exists. Please choose another.
        </div>
    </c:when>
    <c:when test="${param.register == 'fail'}">
        <div class="alert" style="color: red; text-align: center; margin-bottom: 15px;">
            ⚠️ Something went wrong. Please try again.
        </div>
    </c:when>
    <c:when test="${param.register == 'success'}">
        <div class="alert" style="color: green; text-align: center; margin-bottom: 15px;">
            ✅ Registration successful! You can now login.
        </div>
    </c:when>
</c:choose>

    

    <form action="${pageContext.request.contextPath}/insertCompany" method="post">
        <input type="hidden" name="action" value="register">

        <div class="form-row">
            <label>Company Name:</label>
            <input type="text" name="CName" required>
        </div>

        <div class="form-row">
            <label>Address:</label>
            <textarea name="CAddress" required></textarea>
        </div>

        <div class="form-row">
            <label>Post:</label>
            <input type="text" name="CPost">
        </div>

        <div class="form-row">
            <label>Criteria:</label>
            <input type="text" name="CCriteria">
        </div>

        <div class="form-row">
            <label>Username:</label>
            <input type="text" name="CUsername" required>
        </div>
        <div class="form-row">
            <label>Password:</label>
            <input type="password" name="CPassword" placeholder="Enter Password">
        </div>

        <div class="form-row">
            <label>Email:</label>
            <input type="email" name="CEmail">
        </div>

        <div class="form-row">
            <label>Contact:</label>
            <input type="text" name="CContact">
        </div>

        <div class="form-row">
            <label>Educational Cutoff :</label>
            <input type="text" name="CCutoff">
        </div>

        <div class="form-row">
            <label>Aptitude Cutoff :</label>
            <input type="text" name="ACutoff">
        </div>

        <div class="form-row">
            <label>Last Date:</label>
            <input type="date" name="LastDate">
        </div>

        <div class="button-row">
            <button type="reset">Reset</button>
            <button type="submit">Submit</button>
        </div>

    </form>
</div>

<!-- ================= Footer ================= -->
<footer>
     <jsp:include page="footer.jsp"/>
  
</footer>

</body>
</html>
