
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
 .admin-header .logo{
padding-left:0px;
margin:0px;
}
.admin-header {
    width: 100%;
    height: 70px;
    background: #2C3E50;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 20px;
    position: fixed;
    top: 0;
    left: 0;
    z-index: 1000;
    color: white;
}

.admin-header .logo img {
    height: 50px;
    margin-right: 10px;
    vertical-align: middle;
}

.admin-header .logo span {
    font-size: 24px;
    font-weight: bold;
    vertical-align: middle;
}

.admin-header .admin-profile span {
    margin-right: 40px;
}

.admin-header .admin-profile a {
    color: #1ABC9C;
    text-decoration: none;
    font-weight: bold;
    margin-right: 40px;
}

</style>
</head>
<body>
<!-- AdminHeader.jsp -->
<!-- AdminHeader.jsp -->
<header class="admin-header">
    <div class="logo">
        <img src=comapnylogo-WHITE.png alt="Company Logo" />
    </div>
    <div class="admin-profile">
        <span>Welcome - <%= session.getAttribute("username") %></span>
        <a href="Company_Log-out.jsp">Logout</a>
    </div>
</header>


</body>
</html>



</body>
</html>