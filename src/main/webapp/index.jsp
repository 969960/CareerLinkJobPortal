<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
html, body {
    height:100%;
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(135deg,var(--bg-from),var(--bg-to));
}
.table-wrap { width:100%; min-height:707px; box-sizing:border-box; }
.table-wrap table { width:100%; height:100%; border-collapse:collapse; }
.table-wrap td { vertical-align:top; border:0; padding:0; }

.header {
    background: linear-gradient(90deg,var(--blue-strong),#0066cc);
    color:#fff;
    padding:18px;
    text-align:center;
    
}

.menu {
    background: var(--blue-light);
    width: 240px;
    padding:16px;
}

.content {
    background: rgba(255,255,255,0.6);
    text-align:center;
    padding:20px;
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

</style>

</head>
<body>
<div class="table-wrap">
<table>
  <tr class="header1">
    <td colspan="3" class="header">
      <jsp:include page="Header.jsp"/>
    </td>
  </tr>
  <tr>
    <td class="menu">
      <jsp:include page="Menu.jsp"/>
    </td>
    <td class="content">
      <c:choose>
        <c:when test="${param.page == 'register'}">
            <jsp:include page="HeroSection.jsp"/>
        </c:when>
        <c:otherwise>
            <jsp:include page="HeroSection.jsp"/>
        </c:otherwise>
      </c:choose>
    </td>	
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
  <tr>
    <td colspan="3" class="header">
      <jsp:include page="footer.jsp"/>
    </td>
  </tr>
</table>
</div>
</body>
</html>
