<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style> 
.admin-footer {
    width: calc(100% - 220px);
    margin-left: 220px;
    background: #2C3E50;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 30px;
    position: fixed;
    bottom: 0;
    left: 0;
    box-shadow: 0 -2px 8px rgba(0,0,0,0.2);
    z-index: 100;
}

.admin-footer a img {
    width: 25px;
    height: 25px;
    margin-left: 10px;
    vertical-align: middle;
}

.footer-left span,
.footer-right span {
    font-size: 14px;
}

</style>
</head>
<body>

<!-- AdminFooter.jsp -->
<footer class="admin-footer">
    <div class="footer-left">
        <span>© 2025 JobPortal. All rights reserved.</span>
    </div>
    <div class="footer-right">
        <span>Follow Us:</span>
        <a href="#"><img src="images/facebook.png" alt="Facebook"></a>
        <a href="#"><img src="images/twitter.png" alt="Twitter"></a>
        <a href="#"><img src="images/linkedin.png" alt="LinkedIn"></a>
    </div>
</footer>


</body>
</html>