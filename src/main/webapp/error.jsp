<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Error"/>
</jsp:include>

<div class="card">
    <h2>Oops! An error occurred.</h2>
    <p>
        <c:choose>
            <c:when test="${pageContext.errorData.statusCode == 404}">
                Page not found (404).
            </c:when>
            <c:when test="${exception != null}">
                <c:out value="${exception.message}"/>
            </c:when>
            <c:otherwise>
                Something went wrong. Please try again.
            </c:otherwise>
        </c:choose>
    </p>
    <a class="btn" href="${pageContext.request.contextPath}/index.jsp">Go Home</a>
</div>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
