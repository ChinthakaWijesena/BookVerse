<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" uri="https://bookverse.lk/booktag" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Book Details"/>
</jsp:include>

<c:set var="b" value="${requestScope.book}"/>

<c:choose>
    <c:when test="${empty b}">
        <div class="err">Book not found.</div>
        <a class="btn" href="${pageContext.request.contextPath}/books">Back to Books</a>
    </c:when>
    <c:otherwise>
        <div class="card">
            <h2><c:out value="${b.title}"/></h2>
            <p><strong>Author:</strong> <c:out value="${b.author}"/></p>
            <p><strong>Category:</strong> <c:out value="${b.category}"/></p>
            <p><strong>Available Copies:</strong> ${b.copies}</p>
            <p><strong>Price:</strong> Rs. ${b.price}</p>
            <p><strong>Status:</strong> <bv:statusBadge status="${b.status}"/></p>
            <p><strong>Availability Note:</strong> ${b.copies < 2 ? 'Low Stock - Reserve Now!' : 'Good Stock'}</p>

            <c:if test="${b.copies > 0}">
                <form action="${pageContext.request.contextPath}/books" method="post">
                    <input type="hidden" name="action" value="reserve"/>
                    <input type="hidden" name="bookId" value="${b.id}"/>
                    <c:if test="${empty sessionScope.member}">
                        <input type="text" name="memberName" placeholder="Your Name" required/><br/>
                    </c:if>
                    <button type="submit" class="btn">Reserve This Book</button>
                </form>
            </c:if>

            <c:if test="${b.copies <= 0}">
                <div class="err">Sorry, this book is out of stock.</div>
            </c:if>
        </div>
        <a class="btn" href="${pageContext.request.contextPath}/books">Back to Books</a>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
