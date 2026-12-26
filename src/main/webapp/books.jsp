<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Books"/>
</jsp:include>

<h1>Book Catalogue</h1>

<c:if test="${not empty requestScope.message}">
    <div class="msg"><c:out value="${requestScope.message}"/></div>
</c:if>

<form action="${pageContext.request.contextPath}/books" method="get" class="card">
    <input type="hidden" name="action" value="search"/>
    <input type="text" name="q" placeholder="Search by title or author" value="${param.q}"/>
    <button type="submit" class="btn">Search</button>
    <a class="btn" href="${pageContext.request.contextPath}/books">Show All</a>
</form>

<c:set var="bookList" value="${empty requestScope.filteredBooks ? applicationScope.books : requestScope.filteredBooks}"/>

<c:choose>
    <c:when test="${empty bookList}">
        <div class="card">
            <p>No books found. <a href="${pageContext.request.contextPath}/books">Load Books</a></p>
        </div>
    </c:when>
    <c:otherwise>
        <div class="grid">
            <c:forEach var="b" items="${bookList}">
                <tags:bookCard book="${b}"/>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>

<div class="card">
    <h3>Add New Book (Staff)</h3>
    <form action="${pageContext.request.contextPath}/books" method="post">
        <input type="hidden" name="action" value="add"/>
        <input type="text" name="title" placeholder="Book Title" required/><br/>
        <input type="text" name="author" placeholder="Author" required/><br/>
        <input type="text" name="category" placeholder="Category" value="Programming" required/><br/>
        <input type="number" name="copies" placeholder="Copies" value="3" min="1" required/><br/>
        <input type="number" name="price" placeholder="Price" value="1500" min="1" required/><br/>
        <button type="submit" class="btn">Add Book</button>
    </form>
</div>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
