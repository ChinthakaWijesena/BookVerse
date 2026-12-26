<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>${empty param.title ? 'BookVerse' : param.title} - BookVerse Library</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<header>
    <div class="nav-wrap">
        <h2>${initParam.libraryName}</h2>
        <nav>
            <a href="${pageContext.request.contextPath}/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/books">Books</a>
            <a href="${pageContext.request.contextPath}/reservations.jsp">Reservations</a>
            <a href="${pageContext.request.contextPath}/register.jsp">Register</a>
            <a href="${pageContext.request.contextPath}/profile.jsp">Profile</a>
            <a href="${pageContext.request.contextPath}/el-demo.jsp">EL Demo</a>
        </nav>
    </div>
</header>
<div class="container">
