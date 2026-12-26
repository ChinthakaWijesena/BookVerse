<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" uri="https://bookverse.lk/booktag" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Reservations"/>
</jsp:include>

<h1>Reservations</h1>

<c:if test="${not empty requestScope.message}">
    <div class="msg"><c:out value="${requestScope.message}"/></div>
</c:if>

<c:choose>
    <c:when test="${empty applicationScope.reservations}">
        <div class="card">
            <p>No reservations yet. <a href="${pageContext.request.contextPath}/books">Browse Books</a></p>
        </div>
    </c:when>
    <c:otherwise>
        <table>
            <tr>
                <th>ID</th>
                <th>Book Title</th>
                <th>Member Name</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <c:forEach var="r" items="${applicationScope.reservations}">
                <tr>
                    <td>${r.id}</td>
                    <td><c:out value="${r.bookTitle}"/></td>
                    <td><c:out value="${r.memberName}"/></td>
                    <td><bv:statusBadge status="${r.status}"/></td>
                    <td>
                        <c:if test="${r.status eq 'Reserved'}">
                            <form action="${pageContext.request.contextPath}/books" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="return"/>
                                <input type="hidden" name="id" value="${r.id}"/>
                                <button type="submit" class="btn">Return</button>
                            </form>
                        </c:if>
                        <c:if test="${r.status eq 'Returned'}">
                            Done
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
