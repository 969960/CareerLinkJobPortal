<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CareerLink</title>

<style>
:root{
  --blue-strong: #0b4f8a;
  --blue-light: #cfe9ff;
  --bg-from: #ffffff;
  --bg-to: #e6f4ff;
}
html,body{
    height:100%;
    margin:0;
    font-family:'Poppins',sans-serif;
    background: linear-gradient(135deg,var(--bg-from),var(--bg-to));
}

/* Layout */
.table-wrap{
width:100%;
min-height:707px;
box-sizing:border-box;
}
.table-wrap table{
width:100%;
height:100%;
border-collapse:collapse;
}
.table-wrap td{
vertical-align:top;
border:0;
padding:0;
}
.header{
background:linear-gradient(90deg,var(--blue-strong),#0066cc);
color:#fff;
padding:18px;
text-align:center;
}
.menu{
background:var(--blue-light);
width:240px;
padding:16px;
}
.side {
    background: #ffffff; /* White background */
    width:180px;
    padding:12px;
    color:#00334d;
    text-align:left;
    border-radius: 6px;
    box-shadow: 0 0 5px rgba(0,0,0,0.1);
}

/* Right Sidebar News Ticker */
.ticker {
    height: 300px; 
    overflow: hidden; 
    position: relative; 
    padding: 10px;
}

.ticker .items {
    position: absolute;
    top: 100%;
    animation: scrollUp 15s linear infinite; 
}

@keyframes scrollUp {
    0% { top: 100%; }
    100% { top: -100%; }
}

.ticker p {
    margin: 8px 0;
    font-weight: 600;
    color: #0b4f8a; /* Blue text for better readability */
}

.ticker strong {
    display: block;
    font-size: 16px;
    margin-bottom: 10px;
    color: #1ABC9C;
}
/* LOGIN PAGE STYLE */
.login-box{
    max-width:400px;
    
    margin:20px auto;
    background:#fff;
    border-radius:12px;
    padding:30px 40px;
    box-shadow:0 6px 16px rgba(0,0,0,0.15);
    text-align:center;
    padding-top:50px;
    margin-top:50px;
    margin-bottom:100px;
    
}
.login-box input{
    width:90%;
    padding:10px;
    margin:10px 0;
    border-radius:5px;
    border:1px solid #bbb;
    font-size:14px;
}
.login-box button{
    width:95%;
    padding:10px;
    background:var(--blue-strong);
    color:white;
    font-size:16px;
    font-weight:600;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
.alert {
    max-width: 350px;
    margin: 0 auto 20px auto; /* centered */
    padding: 12px 20px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 500;
    text-align: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

/* Error alert */
.alert-error {
    background: #ffeaea; /* subtle red background */
    color: #c62828;      /* deep red text */
    border-left: 4px solid #c62828;
}

/* Success alert (optional for future) */
.alert-success {
    background: #eaf9ea; /* subtle green background */
    color: #2e7d32;      /* deep green text */
    border-left: 4px solid #2e7d32;
}


.login-box button:hover{opacity:0.9;}
</style>
<script>
    // Hide alert after 5 seconds (5000ms)
    setTimeout(function() {
        var alertBox = document.getElementById("loginAlert");
        if(alertBox){
            alertBox.style.transition = "opacity 0.5s ease, transform 0.5s ease";
            alertBox.style.opacity = "0";
            alertBox.style.transform = "translateY(-20px)";
            setTimeout(function(){ alertBox.remove(); }, 500); // remove after fade
        }
    }, 5000);
</script>

</head>

<body>
<div class="table-wrap">
<table>
    <!-- HEADER -->
    <tr>
        <td colspan="3" class="header">
            <jsp:include page="Header.jsp"/>
        </td>
    </tr>

    <tr>
        <!-- LEFT MENU -->
        <td class="menu">
            <jsp:include page="Menu.jsp"/>
        </td>

        <!-- MAIN CONTENT -->
        <td class="content">
   
            <!-- LOGIN BOX DIRECTLY HERE -->
            <div class="login-box">
              <% 
  				  String error = request.getParameter("error");
   			 if (error != null && !error.trim().isEmpty()) { 
     			   String cls = "alert-error";
       				 String msg = "Invalid username or password"; // professional message
        	if("exception".equals(error)) {
        		    msg = "Something went wrong. Please try again.";
      		  }
			%>
   				 <div id="loginAlert" class="alert <%= cls %>">
      	  <%= msg %>
   			 </div>
				<% } %>

                <h2 style="color:#0b4f8a;">Login</h2>

                <form action="${pageContext.request.contextPath}/Login" method="post">
                    <input type="text" name="username" placeholder="Username" required><br>
                    <input type="password" name="password" placeholder="Password" required><br>
                    <button type="submit">Login</button>
                </form>

                <p style="margin-top:15px;font-size:14px;">
                    New Employee? <a href="Registration.jsp">Register Here</a><br>
                    New Company? <a href="Company_Registration.jsp">Register Here</a>
                </p>
            </div>

        </td>

        <!-- RIGHT SIDE BAR -->
            <td class="side">
        <div class="ticker" aria-hidden="false">
            <div class="items">
                <p><strong>Latest News:</strong></p>
                <p>New IT jobs posted today – 50+ openings!</p>
                <p>Company XYZ is hiring fresh graduates in Marketing.</p>
                <p>Finance sector recruitment drive starts this week.</p>
                <p>Webinar: How to crack interviews in 2025, register now!</p>
                <p>Top 10 resume tips to get noticed by recruiters.</p>
            </div>
        </div>
    </td>

    </tr>

    <!-- FOOTER -->
    <tr>
        <td colspan="3" class="header">
            <jsp:include page="footer.jsp"/>
        </td>
    </tr>

</table>
</div>
</body>
</html>
