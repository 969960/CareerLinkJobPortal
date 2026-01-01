<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.employee.model.user"%>
<%
    if(session == null || session.getAttribute("username") == null){
        response.sendRedirect("Login.jsp");
        return;
    }

    String username = (String) session.getAttribute("username");
    com.employee.dao.registrationDAO dao = new com.employee.dao.registrationDAO();
    user u = dao.getUserByUsername(username);

    if(u == null){
        response.sendRedirect("Login.jsp");
        return;
    }
%>



<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7f8;
        margin: 0;
        padding: 0;
    }
    .container {
        max-width: 700px;
        margin: 40px auto;
        background: #fff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }
    h3 {
        text-align: center;
        color: #333;
    }
    form {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }
    label {
        font-weight: bold;
        margin-bottom: 5px;
        display: block;
    }
    input[type="text"], input[type="email"], input[type="number"], textarea, select {
        width: 100%;
        padding: 10px;
        border-radius: 5px;
        border: 1px solid #ccc;
        box-sizing: border-box;
    }
    textarea {
        resize: vertical;
    }
    .radio-group {
        display: flex;
        gap: 20px;
        align-items: center;
    }
    .advanced-field {
        display: none;
        padding: 15px;
        border-left: 4px solid #007bff;
        background-color: #f1f8ff;
        border-radius: 5px;
    }
    button {
        padding: 12px;
        background-color: #007bff;
        color: #fff;
        font-size: 16px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        transition: 0.3s;
    }
    button:hover {
        background-color: #0056b3;
    }
</style>

<script>
function toggleAdvancedFields(){
    const exp = document.getElementById("experienced");
    const adv = document.querySelectorAll(".advanced-field");
    adv.forEach(f => f.style.display = exp.checked ? "block" : "none");
}

window.onload = function(){
    if("<%=u.getCategory()%>" == "Experienced") document.getElementById("experienced").checked = true;
    else document.getElementById("fresher").checked = true;
    toggleAdvancedFields();

    document.getElementById("experienced").onclick = toggleAdvancedFields;
    document.getElementById("fresher").onclick = toggleAdvancedFields;
};
</script>
</head>
<body>
<div class="container">
<h3>Edit Profile</h3>
<form action="updateUser" method="post">

<label>Username</label>
<input type="text" name="username" value="<%=u.getUsername()%>" readonly>

<label>Email</label>
<input type="email" name="email" value="<%=u.getEmail()%>" readonly>

<label>Mobile</label>
<input type="text" name="telephone" value="<%=u.getPhone()%>">

<label>Name</label>
<input type="text" name="name" value="<%=u.getName()%>">

<label>College Name</label>
<input type="text" name="college" value="<%=u.getCollege()%>">

<label>College Phone</label>
<input type="text" name="collegephone" value="<%=u.getCollegePhone()%>">

<label>College Email</label>
<input type="email" name="collegeemail" value="<%=u.getCollegeEmail()%>">

<label>Branch</label>
<select name="branch">
    <option value="Computer Science" <%= "Computer Science".equals(u.getBranch())?"selected":""%>>Computer Science</option>
    <option value="Information Technology" <%= "Information Technology".equals(u.getBranch())?"selected":""%>>IT</option>
    <option value="Mechanical" <%= "Mechanical".equals(u.getBranch())?"selected":""%>>Mechanical</option>
    <option value="Electronics" <%= "Electronics".equals(u.getBranch())?"selected":""%>>Electronics</option>
    <option value="Civil" <%= "Civil".equals(u.getBranch())?"selected":""%>>Civil</option>
</select>

<label>Degree</label>
<select name="degree">
    <option value="BTech" <%= "BTech".equals(u.getDegree())?"selected":""%>>BTech</option>
    <option value="BCA" <%= "BCA".equals(u.getDegree())?"selected":""%>>BCA</option>
    <option value="BSc" <%= "BSc".equals(u.getDegree())?"selected":""%>>BSc</option>
    <option value="MCA" <%= "MCA".equals(u.getDegree())?"selected":""%>>MCA</option>
    <option value="MTech" <%= "MTech".equals(u.getDegree())?"selected":""%>>MTech</option>
</select>

<label>Marks</label>
<input type="number" step="0.01" name="markDegree" value="<%=u.getPercentDegree()%>">

<label>State</label>
<input type="text" name="state" value="<%=u.getState()%>">

<label>Pincode</label>
<input type="text" name="pin" value="<%=u.getPincode()%>">

<label>Address</label>
<textarea name="address"><%=u.getAddress()%></textarea>

<label>Category</label>
<div class="radio-group">
    <input type="radio" id="fresher" name="category" value="Fresher">Fresher
    <input type="radio" id="experienced" name="category" value="Experienced">Experienced
</div>

<!-- Advanced Fields -->
<div class="advanced-field">
    <label>Experience (Years)</label>
    <input type="number" name="expyears" value="<%=u.getExperience()%>">

    <label>Company</label>
    <input type="text" name="company" value="<%=u.getCompany()%>">

    <label>Designation</label>
    <input type="text" name="designation" value="<%=u.getDesignation()%>">

    <label>Salary</label>
    <input type="number" step="0.01" name="salary" value="<%=u.getSalary()%>">

    <label>Company Address</label>
    <textarea name="companyAddress"><%=u.getCompanyAddress()%></textarea>
</div>

<button type="submit">Update Profile</button>
        <button href="Employee_Home_Page.jsp"> Back To Profile </button>

</form>
</div>
</body>
</html>
