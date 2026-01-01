<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String cname = (String) session.getAttribute("CName");
    if (cname == null) cname = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Job Profile | CareerLink</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background-color: #f8fafc;
    margin: 0;
    padding: 20px;
}

.container {
    width: 90%;
    max-width: 900px;
    margin: auto;
    background: #fff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #0b4f8a;
    font-size: 26px;
    margin-bottom: 25px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px 30px;
}

label {
    font-weight: 500;
    color: #333;
    display: block;
    margin-bottom: 6px;
}

input, textarea, select {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 14px;
    box-sizing: border-box;
}

input:focus, textarea:focus, select:focus {
    border-color: #0b4f8a;
    outline: none;
}

.full-width { grid-column: 1 / -1; }

button {
    background: linear-gradient(90deg, #0b4f8a, #007bff);
    color: #fff;
    padding: 12px 20px;
    border: none;
    border-radius: 30px;
    font-size: 16px;
    cursor: pointer;
    font-weight: 500;
    width: 100%;
    text-align: center;
}

button:hover {
    background: linear-gradient(90deg, #007bff, #0b4f8a);
}
</style>
</head>
<body>

<div class="container">
<h2>📝 Add New Job Profile</h2>

<form action="insert_JobProfile" method="post">
    <div class="form-grid">
        <!-- Company Name -->
        <div>
            <label>Company Name</label>
            <input type="text" name="CName" value="<%= cname %>" readonly 
                   style="background-color:#f1f5f9; color:#555;">
        </div>

        <!-- Job Title -->
        <div>
            <label>Job Title</label>
            <input type="text" name="jobTitle" placeholder="e.g. Software Engineer" required>
        </div>

        <!-- Experience -->
        <div>
            <label>Experience</label>
            <select name="experience" required>
                <option value="">Select</option>
                <option>Fresher</option>
                <option>0-1 years</option>
                <option>1-3 years</option>
                <option>3+ years</option>
            </select>
        </div>

        <!-- Salary -->
        <div>
            <label>Salary</label>
            <input type="text" name="salary" placeholder="e.g. ₹4,00,000 - ₹6,00,000" required>
        </div>

        <!-- Minimum % -->
        <div>
            <label>Minimum %</label>
            <select name="minPercentage" required>
                <option value="">Select</option>
                <option>50%</option>
                <option>60%</option>
                <option>70%</option>
                <option>80%</option>
            </select>
        </div>

        <!-- Year of Passing -->
        <div>
            <label>Year of Passing</label>
            <select name="yop" required>
                    <option>2010</option>
                    <option>2011</option>
                    <option>2012</option>
                    <option>2013</option>
                    <option>2014</option>
                    <option>2015</option>
                    <option>2016</option>
            </select>
        </div>

        <!-- Number of Vacancies -->
        <div>
            <label>Number Of Vacancies</label>
            <input type="number" name="NoOfVac" min="1" max="25" required>
        </div>

        <!-- Last Date -->
        <div>
            <label>Last Date</label>
            <input type="date" name="LastDate" required>
        </div>

        <!-- Eligibility Criteria -->
        <div class="full-width">
            <label>Eligibility Criteria</label>
            <textarea name="criteria" rows="3" placeholder="Enter degree, skills, or requirements"></textarea>
        </div>

        <!-- Job Description -->
        <div class="full-width">
            <label>Job Description</label>
            <textarea name="description" rows="4" placeholder="Briefly describe the role"></textarea>
        </div>

        <!-- Submit Button -->
    </div>
        <div class="full-width">
            <button type="submit">Add Job Profile</button>
        </div>
</form>
</div>



</body>
</html>
