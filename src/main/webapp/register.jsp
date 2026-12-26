<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="Member Register"/>
</jsp:include>

<h1>Member Registration</h1>

<c:if test="${not empty requestScope.error}">
    <div class="err"><c:out value="${requestScope.error}"/></div>
</c:if>

<div class="card">
    <form action="${pageContext.request.contextPath}/process.jsp" method="post">
        <label>Full Name:</label><br/>
        <input type="text" name="name" placeholder="Enter your name" required/><br/>

        <label>Email:</label><br/>
        <input type="email" name="email" placeholder="Enter your email" required/><br/>

        <label>Contact Number:</label><br/>
        <input type="text" name="contact" placeholder="Enter contact number" required/><br/>

        <label>Membership Type:</label><br/>
        <select name="membershipType">
            <option value="Student">Student</option>
            <option value="Standard">Standard</option>
            <option value="Premium">Premium</option>
        </select><br/>

        <label>Interests:</label><br/>
        <label><input type="checkbox" name="interests" value="Java" checked/> Java</label>
        <label><input type="checkbox" name="interests" value="Web"/> Web</label>
        <label><input type="checkbox" name="interests" value="Database"/> Database</label>
        <br/><br/>

        <button type="submit" class="btn">Register</button>
    </form>
</div>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
