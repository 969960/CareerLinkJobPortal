<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, com.Admin.dao.AdminDashboardDAO"%>
<%@ page import="java.util.*, com.admin_web.AdminDashboardServlet"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<%
    // Assuming admin login is already checked in servlet
    AdminDashboardDAO dao = new AdminDashboardDAO();
    Map<String, Integer> stats = dao.getDashboardStats();
%>
<%
if (session == null || session.getAttribute("username") == null) {
    response.sendRedirect("index.jsp?logout=1");
    return;
}
%>
<%
    int activeUsers = com.Admin.listener.ActiveUserListener.getActiveUsers();
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: #f5f7fa;
    }

    .main-content {
        margin-left: 240px;
        padding: 40px;
        margin-top:50px;
    }

    .dashboard-title {
        font-size: 32px;
        font-weight: 700;
        color: #2c3e50;
        margin-bottom: 40px;
    }

    .cards-container {
        display: flex;
        gap: 25px;
        flex-wrap: wrap;
        justify-content: center;
        margin-bottom: 50px;
    }

    .card-stat {
        background: #fff;
        width: 260px;
        border-radius: 14px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        text-align: center;
        padding: 25px;
        transition: transform .3s;
    }

    .card-stat:hover {
        transform: translateY(-7px);
    }

    .stats-number {
        font-size: 40px;
        font-weight: 700;
        color: #2c3e50;
    }

    .stats-label {
        font-size: 18px;
        color: #7f8c8d;
    }

    .charts-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-evenly;
        gap: 40px;
    }

    canvas {
        background: white;
        padding: 25px;
        border-radius: 14px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        height: 460px !important;
        max-width: 500px;
    }

    @media(max-width: 900px){
        .main-content { margin-left: 0; padding: 20px; }
        .charts-container { flex-direction: column; align-items: center; }
    }
</style>


</head>

<body>

<jsp:include page="AdminHeader.jsp" />
<jsp:include page="AdminSidebar.jsp" />

<div class="main-content">

    <div class="dashboard-title">Admin Dashboard</div>

    <!-- Cards Section -->
    <div class="cards-container">

        <div class="card-stat">
            <div id="countUsers" class="stats-number">0</div>
            <div class="stats-label">Total Users</div>
        </div>

        <div class="card-stat">
            <div id="countCompanies" class="stats-number">0</div>
            <div class="stats-label">Total Companies</div>
        </div>

        <div class="card-stat">
            <div id="countJobs" class="stats-number">0</div>
            <div class="stats-label">Total Jobs</div>
        </div>

		<div class="card-stat">
   			 <div id="activeUsersCount" class="stats-number">0</div>
  			  <div class="stats-label">Active Users</div>
		</div>

	<script>
		function refreshActiveUsers() {
   		 fetch('ActiveUsersServlet')  // servlet URL
        .then(response => response.text())
        .then(data => {
            document.getElementById('activeUsersCount').innerText = data;
        });
}

// Refresh every 10 seconds
setInterval(refreshActiveUsers, 5000);

// Initial load
refreshActiveUsers();
</script>
	
    </div>

    <!-- Charts Section -->
    <div class="charts-container">
        <canvas id="barChart"></canvas>
        <canvas id="pieChart"></canvas>
    </div>

</div>

<jsp:include page="SmallFooter.jsp" />

<script>
/* ------------------------- COUNTER ANIMATION -------------------------- */
function animateValue(id, start, end, duration) {
    let obj = document.getElementById(id);
    let range = end - start;
    let stepTime = Math.abs(duration / range);
    let current = start;

    let timer = setInterval(function() {
        current++;
        obj.innerText = current;
        if (current == end) clearInterval(timer);
    }, stepTime);
}

animateValue("countUsers", 0, <%= stats.get("users") %>, 700);
animateValue("countCompanies", 0, <%= stats.get("companies") %>, 800);
animateValue("countJobs", 0, <%= stats.get("jobs") %>, 900);

/* ---------------------------- BAR CHART ---------------------------- */
const barCtx = document.getElementById('barChart').getContext('2d');
new Chart(barCtx, {
    type: 'bar',
    data: {
        labels: ['Users', 'Companies', 'Jobs'],
        datasets: [{
            label: 'Count',
            data: [<%= stats.get("users") %>, <%= stats.get("companies") %>, <%= stats.get("jobs") %>],
            backgroundColor: ['#1abc9c', '#3498db', '#9b59b6']
        }]
    },
    options: {
        responsive: true,
        animation: { duration: 1500 },
        plugins: {
            legend: { display: false },
            title: { display: true, text: 'Overview Statistics' }
        },
        scales: { y: { beginAtZero: true } }
    }
});

/* ---------------------------- PIE CHART ---------------------------- */
const pieCtx = document.getElementById('pieChart').getContext('2d');
new Chart(pieCtx, {
    type: 'pie',
    data: {
        labels: ['Users', 'Companies', 'Jobs'],
        datasets: [{
            data: [<%= stats.get("users") %>, <%= stats.get("companies") %>, <%= stats.get("jobs") %>],
            backgroundColor: ['#1abc9c', '#3498db', '#9b59b6']
        }]
    },
    options: {
        responsive: true,
        animation: { duration: 1500 },
        plugins: { title: { display: true, text: 'Stats Distribution' } }
    }
});
</script>

</body>
</html>
