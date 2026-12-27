<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Member Profile"/>
</jsp:include>

<h1>Member Profile</h1>

<c:if test="${param.status eq 'success'}">
    <div class="msg">Registration Successful!</div>
</c:if>

<c:choose>
    <c:when test="${empty sessionScope.member}">
        <div class="card">
            <p>No member registered yet.</p>
            <a class="btn" href="${pageContext.request.contextPath}/register.jsp">Register Now</a>
        </div>
    </c:when>
    <c:otherwise>
        <jsp:useBean id="member" class="lk.jiat.wcd2.model.Member" scope="session"/>
        <div class="card">
            <ul>
                <li><strong>Name:</strong> <jsp:getProperty name="member" property="name"/></li>
                <li><strong>Email:</strong> <jsp:getProperty name="member" property="email"/></li>
                <li><strong>Contact:</strong> <jsp:getProperty name="member" property="contact"/></li>
                <li><strong>Membership:</strong> <jsp:getProperty name="member" property="membershipType"/></li>
                <li><strong>Interests:</strong>
                    <c:forEach var="item" items="${member.interests}">
                        <span><c:out value="${item}"/> </span>
                    </c:forEach>
                </li>
            </ul>
            <c:if test="${not empty paramValues.interests}">
                <p><strong>Primary Interest:</strong> <c:out value="${paramValues.interests[0]}"/></p>
            </c:if>
        </div>
    </c:otherwise>
</c:choose>

<div class="card">
    <h3>Session &amp; Device Info</h3>
    <ul>
        <li><strong>Session Visits:</strong> ${sessionScope.visits}</li>
        <li><strong>Last Viewed Book:</strong> <c:out value="${empty cookie.lastBook ? 'None yet' : cookie.lastBook.value}"/></li>
        <li><strong>Preferred Language:</strong> <c:out value="${headerValues['Accept-Language'][0]}"/></li>
        <li><strong>Browser:</strong> <c:out value="${header['User-Agent']}"/></li>
        <li><strong>Request Method:</strong> ${pageContext.request.method} (${pageContext.request.contextPath})</li>
    </ul>
</div>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
