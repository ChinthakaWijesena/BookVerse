<%@ tag pageEncoding="UTF-8" %>
<%@ taglib prefix="bv" uri="https://bookverse.lk/booktag" %>
<%@ attribute name="book" type="lk.jiat.wcd2.model.Book" required="true" %>

<div class="card">
    <h3>${book.title}</h3>
    <p>Author: ${book.author}</p>
    <p>Category: ${book.category} | Copies: ${book.copies}</p>
    <p>Price: Rs. ${book.price}</p>
    <p><bv:statusBadge status="${book.status}"/></p>
    <a class="btn" href="${pageContext.request.contextPath}/books?action=details&id=${book.id}">View Details</a>
</div>
