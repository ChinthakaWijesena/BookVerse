<%@ page import="java.util.Date" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Home"/>
</jsp:include>

<c:set var="today" value="<%= new Date() %>" scope="page"/>
<c:set var="visits" value="${empty sessionScope.visits ? 1 : sessionScope.visits + 1}" scope="session"/>

<div class="card">
    <h1>Welcome to <c:out value="${initParam.libraryName}"/></h1>
    <p>Browse our collection, reserve available copies, and manage your library membership in one place.</p>
    <c:catch var="dateError">
        <p>Today: <fmt:formatDate type="date" value="${pageScope.today}"/> | Your visits: ${sessionScope.visits}</p>
    </c:catch>
    <c:if test="${dateError != null}">
        <p>Your visits: ${sessionScope.visits}</p>
    </c:if>

    <%-- Example of jsp:element with jsp:attribute --%>
    <jsp:element name="a">
        <jsp:attribute name="href">${pageContext.request.contextPath}/books</jsp:attribute>
        <jsp:attribute name="class">btn</jsp:attribute>
        <jsp:body>Browse Books</jsp:body>
    </jsp:element>
    <a class="btn" href="${pageContext.request.contextPath}/register.jsp">Register Member</a>
</div>

<div class="grid">
    <div class="card">
        <h3>Total Books</h3>
        <p>${empty applicationScope.books ? 'Click Books to load' : applicationScope.books.size()}</p>
    </div>
    <div class="card">
        <h3>Total Reservations</h3>
        <p>${empty applicationScope.reservations ? 0 : applicationScope.reservations.size()}</p>
    </div>
    <div class="card">
        <h3>Active Member</h3>
        <p>${empty sessionScope.member ? 'Guest' : sessionScope.member.name}</p>
    </div>
</div>

<c:if test="${not empty applicationScope.books}">
    <div class="card">
        <h3>Featured Book</h3>
        <p><strong>${applicationScope.books[0].title}</strong> by ${applicationScope.books[0].author}</p>
        <c:if test="${not empty cookie.lastBook}">
            <p>Last viewed: <c:out value="${cookie.lastBook.value}"/></p>
        </c:if>
    </div>
</c:if>

<c:set var="tempNotice" value="" scope="page"/>
<c:remove var="tempNotice" scope="page"/>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
