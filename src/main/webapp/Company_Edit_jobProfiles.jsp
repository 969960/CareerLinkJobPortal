<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.jobprofile.model.JobProfile, com.jobprofile.dao.JobProfileDAO"%>

<%
    String jobIdStr = request.getParameter("jobId");
    if(jobIdStr == null){ response.sendRedirect("View_CompanyProfilesFOr_Employers.jsp"); return; }

    int jobId = Integer.parseInt(jobIdStr);
    JobProfileDAO dao = new JobProfileDAO();
    JobProfile jp = dao.getJobProfileById(jobId);
    if(jp == null){ response.sendRedirect("View_CompanyProfilesFOr_Employers.jsp"); return; }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job Profile | CareerLink</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background-color: #f8fafc;
    margin: 0;
    padding: 30px;
}

.container {
    max-width: 900px;
    margin: auto;
    background: #ffffff;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    animation: fadeIn 0.7s ease;
}

@keyframes fadeIn {
    from {opacity: 0; transform: translateY(15px);}
    to {opacity: 1; transform: translateY(0);}
}

h2 {
    text-align: center;
    color: #0b4f8a;
    font-size: 26px;
    margin-bottom: 25px;
    letter-spacing: 0.5px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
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
    transition: 0.3s;
}

input:focus, textarea:focus, select:focus {
    border-color: #0b4f8a;
    box-shadow: 0 0 5px rgba(11, 79, 138, 0.3);
    outline: none;
}

textarea {
    resize: vertical;
}

.full-width {
    grid-column: span 2;
}

button {
    background: linear-gradient(90deg, #0b4f8a, #007bff);
    color: #fff;
    padding: 12px 20px;
    border: none;
    border-radius: 30px;
    font-size: 16px;
    cursor: pointer;
    font-weight: 500;
    transition: 0.3s ease;
    grid-column: span 2;
}

button:hover {
    background: linear-gradient(90deg, #007bff, #0b4f8a);
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}
</style>
</head>
<body>

<div class="container">
<h2>✏️ Edit Job Profile</h2>

<form action="Edit_Jobprofile" method="post">
<div class="form-grid">
<input type="hidden" name="id" value="<%= jp.getId() %>">

<div>
<label>Company Name</label>
<input type="text" name="CName" value="<%= jp.getCName() %>" readonly style="background-color:#f1f5f9; color:#555;">
</div>

<div>
<label>Job Title</label>
<input type="text" name="jobTitle" value="<%= jp.getJobTitle() %>" required>
</div>

<div>
<label>Experience</label>
<select name="experience" required>
<option value="Fresher" <%= "Fresher".equals(jp.getExperience())?"selected":"" %>>Fresher</option>
<option value="0-1 years" <%= "0-1 years".equals(jp.getExperience())?"selected":"" %>>0-1 years</option>
<option value="1-3 years" <%= "1-3 years".equals(jp.getExperience())?"selected":"" %>>1-3 years</option>
<option value="3+ years" <%= "3+ years".equals(jp.getExperience())?"selected":"" %>>3+ years</option>
</select>
</div>

<div>
<label>Salary</label>
<input type="text" name="salary" value="<%= jp.getSalary() %>" required>
</div>

<div>
<label>Minimum %</label>
<select name="minPercentage" required>
<option value="50%" <%= "50%".equals(jp.getMinPercentage())?"selected":"" %>>50%</option>
<option value="60%" <%= "60%".equals(jp.getMinPercentage())?"selected":"" %>>60%</option>
<option value="70%" <%= "70%".equals(jp.getMinPercentage())?"selected":"" %>>70%</option>
<option value="80%" <%= "80%".equals(jp.getMinPercentage())?"selected":"" %>>80%</option>
</select>
</div>

<div>
<label>Year of Passing</label>
<select name="yop" required>
 					<option>2010</option>
                    <option>2011</option>
                    <option>2012</option>
                    <option>2013</option>
                    <option>2014</option>
                    <option>2015</option>
                    <option>2016</option></select>
</div>

<div>
<label>Number Of Vacancies</label>
<input type="number" name="NoOfVac" value="<%= jp.getNoOfVac() %>" required>
</div>

<div>
<label>Last Date</label>
<input type="date" name="LastDate" value="<%= jp.getLastDate() %>" required>
</div>

<div class="full-width">
<label>Eligibility Criteria</label>
<textarea name="criteria" rows="3"><%= jp.getCriteria() %></textarea>
</div>

<div class="full-width">
<label>Job Description</label>
<textarea name="description" rows="4"><%= jp.getDescription() %></textarea>
</div>

<div class="full-width">
<button type="submit">Update Job Profile</button>
</div>

</div>
</form>
</div>

</body>
</html>
