<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:useBean id="member" class="lk.jiat.wcd2.model.Member" scope="session"/>
<jsp:setProperty name="member" property="*"/>

<c:if test="${empty member.name || empty member.email}">
    <c:set var="error" value="Name and Email are required!" scope="request"/>
    <jsp:forward page="register.jsp"/>
</c:if>

<jsp:forward page="profile.jsp">
    <jsp:param name="status" value="success"/>
</jsp:forward>
