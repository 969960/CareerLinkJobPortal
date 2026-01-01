<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #dbeafe, #bfdbfe);
    margin: 0;
    padding: 0;
}

/* ================= Navbar removed - use Header.jsp ================= */

/* Container for form */
.container {
    max-width: 650px;
    margin: 40px auto;
    background: #fff;
    border-radius: 12px;
    padding: 25px 35px;
    box-shadow: 0 6px 16px rgba(0,0,0,0.15);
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
}

textarea {
    height: 60px;
    resize: none;
}

.marks-row {
    display: flex;
    align-items: center;
    margin-bottom: 12px;
}

.marks-row .input-group {
    display: flex;
    gap: 8px;
}

.marks-row .input-group input {
    width: 70px;
    padding: 5px;
    border-radius: 5px;
    border: 1px solid #bbb;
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
    }, 5000); // hides after 5 seconds
};
</script>

<script>
function setVal(value) {
    const disabled = (value === "Fresher");
    document.getElementById("experience").disabled = disabled;
    document.getElementById("company").disabled = disabled;
    document.getElementById("designation").disabled = disabled;
    document.getElementById("salary").disabled = disabled;
    document.getElementById("companyAddress").disabled = disabled;
}

function check() {
    let form = document.forms["form1"];
    const required = ["name", "gender", "dob", "college", "username", "password", "email"];
    for (let field of required) {
        if (form[field].value.trim() === "") {
            alert("Please enter " + field);
            form[field].focus();
            return false;
        }
    }
    if (form.password.value.length < 8) {
        alert("Password must be at least 8 characters");
        form.password.focus();
        return false;
    }
    if (!form.email.value.includes("@") || !form.email.value.includes(".")) {
        alert("Enter a valid email");
        form.email.focus();
        return false;
    }
    if (form.collegePhone.value && isNaN(form.collegePhone.value)) {
        alert("College phone must be numeric");
        form.collegePhone.focus();
        return false;
    }
    if (form.phone.value && isNaN(form.phone.value)) {
        alert("Telephone must be numeric");
        form.phone.focus();
        return false;
    }
    if (form.pincode.value && (isNaN(form.pincode.value) || form.pincode.value.length !== 6)) {
        alert("Pincode must be a 6-digit number");
        form.pincode.focus();
        return false;
    }
    return true;
}
</script>
</head>

<body>

<!-- Include Header -->
<jsp:include page="Header.jsp"/>

<div class="container">
    <h3>Registration Form</h3>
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
        <div class="alert"  style="color: green; text-align: center; margin-bottom: 15px;">
            ✅ Registration successful! You can now login.
        </div>
    </c:when>
</c:choose>
    
    <form name="form1" action="${pageContext.request.contextPath}/insertUser" method="post" onsubmit="return check()">

        <div class="form-row">
            <label>Name:</label>
            <input type="text" name="name" id="name" required>
        </div>

        <div class="form-row">
            <label>Gender:</label>
            <select name="gender" id="gender" required>
                <option value="">Select</option>
                <option>Male</option>
                <option>Female</option>
                <option>Other</option>
            </select>
        </div>

        <div class="form-row">
            <label>Date of Birth:</label>
            <input type="date" name="dob" id="dob" required>
        </div>

        <div class="form-row">
            <label>College Name:</label>
            <input type="text" name="college" id="college" required>
        </div>

        <div class="form-row">
            <label>College Phone:</label>
            <input type="text" name="collegephone" id="collegePhone">
        </div>

        <div class="form-row">
            <label>College Email:</label>
            <input type="email" name="collegeemail" id="collegeEmail">
        </div>

        <div class="form-row">
            <label>Branch:</label>
            <select name="branch" id="branch">
                <option value="">Select</option>
                <option>Computer Science</option>
                <option>Information Technology</option>
                <option>Mechanical</option>
                <option>Electronics</option>
                <option>Civil</option>
            </select>
        </div>

        <div class="marks-row">
            <label>Marks (%):</label>
            <div class="input-group">
                <input type="number" step="0.01" name="percent10" placeholder="10th">
                <input type="number" step="0.01" name="percent12" placeholder="12th">
                <input type="number" step="0.01" name="markDegree" placeholder="Degree">
            </div>
        </div>

        <div class="form-row">
            <label>Degree:</label>
            <select name="degree" id="degree">
                <option value="">Select</option>
                <option>BTech</option>
                <option>BCA</option>
                <option>BSc</option>
                <option>MCA</option>
                <option>MTech</option>
            </select>
        </div>

        <div class="form-row">
            <label>Username:</label>
            <input type="text" name="username" id="username" required>
        </div>

        <div class="form-row">
            <label>Password:</label>
            <input type="password" name="password" id="password" required>
        </div>

        <div class="form-row">
            <label>Email ID:</label>
            <input type="email" name="email" id="email" required>
        </div>

        <div class="form-row">
            <label>Telephone:</label>
            <input type="text" name="phone" id="phone">
        </div>

        <div class="form-row">
            <label>Address:</label>
            <textarea name="address" id="address"></textarea>
        </div>

        <div class="form-row">
            <label>State:</label>
            <select name="state" id="state">
                <option value="">Select</option>
                <option>Maharashtra</option>
                <option>Karnataka</option>
                <option>Tamil Nadu</option>
                <option>Gujarat</option>
                <option>Delhi</option>
            </select>
        </div>

        <div class="form-row">
            <label>Pincode:</label>
            <input type="text" name="pincode" id="pincode">
        </div>

        <div class="form-row">
            <label>Category:</label>
            <select name="category" id="category" onchange="setVal(this.value)">
                <option value="">Select</option>
                <option value="Fresher">Fresher</option>
                <option value="Experienced">Experienced</option>
            </select>
        </div>

        <div class="form-row">
            <label>Experience (Years):</label>
            <input type="number" name="experience" id="experience" min="0">
        </div>

        <div class="form-row">
            <label>Company:</label>
            <input type="text" name="company" id="company">
        </div>

        <div class="form-row">
            <label>Designation:</label>
            <input type="text" name="designation" id="designation">
        </div>

        <div class="form-row">
            <label>Salary:</label>
            <input type="number" name="salary" id="salary" step="0.01">
        </div>

        <div class="form-row">
            <label>Company Address:</label>
            <textarea name="companyAddress" id="companyAddress"></textarea>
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
