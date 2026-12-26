<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/fragments/header.jsp">
    <jsp:param name="title" value="EL Demo"/>
</jsp:include>

<c:set var="pageMsg" value="Hello from pageScope!" scope="page"/>
<c:set var="reqMsg" value="Hello from requestScope!" scope="request"/>
<c:set var="tempVar" value="To be removed" scope="page"/>
<c:remove var="tempVar" scope="page"/>

<h1>Expression Language (EL) Implicit Objects Demo</h1>
<p><a class="btn" href="el-demo.jsp?topic=JSP&tag=EL&tag=JSTL">Test Query Params</a></p>

<table>
    <tr>
        <th>Implicit Object</th>
        <th>Expression</th>
        <th>Output</th>
    </tr>
    <tr>
        <td>pageScope</td>
        <td><code>\${pageScope.pageMsg}</code></td>
        <td>${pageScope.pageMsg}</td>
    </tr>
    <tr>
        <td>requestScope</td>
        <td><code>\${requestScope.reqMsg}</code></td>
        <td>${requestScope.reqMsg}</td>
    </tr>
    <tr>
        <td>sessionScope</td>
        <td><code>\${sessionScope.visits}</code></td>
        <td>${sessionScope.visits}</td>
    </tr>
    <tr>
        <td>param</td>
        <td><code>\${param.topic}</code></td>
        <td>${empty param.topic ? '(none)' : param.topic}</td>
    </tr>
    <tr>
        <td>paramValues</td>
        <td><code>\${paramValues.tag[0]}</code>, <code>\${paramValues['tag'][1]}</code></td>
        <td>${empty paramValues.tag ? '(none)' : paramValues.tag[0]} ${paramValues['tag'][1]}</td>
    </tr>
    <tr>
        <td>header</td>
        <td><code>\${header['User-Agent']}</code></td>
        <td>${header['User-Agent']}</td>
    </tr>
    <tr>
        <td>headerValues</td>
        <td><code>\${headerValues['Accept-Language'][0]}</code></td>
        <td>${headerValues['Accept-Language'][0]}</td>
    </tr>
    <tr>
        <td>cookie</td>
        <td><code>\${cookie.lastBook.value}</code></td>
        <td>${empty cookie.lastBook ? '(open a book first)' : cookie.lastBook.value}</td>
    </tr>
    <tr>
        <td>initParam</td>
        <td><code>\${initParam.libraryName}</code></td>
        <td>${initParam.libraryName}</td>
    </tr>
    <tr>
        <td>pageContext</td>
        <td><code>\${pageContext.request.method}</code></td>
        <td>${pageContext.request.method} (${pageContext.request.contextPath})</td>
    </tr>
    <tr>
        <td>Collection Operator []</td>
        <td><code>\${applicationScope.books[0].title}</code></td>
        <td>${empty applicationScope.books ? '(click Books first)' : applicationScope.books[0].title}</td>
    </tr>
</table>

<div class="card">
    <h3>JSTL c:catch Example</h3>
    <c:catch var="err">
        <%
            int x = 10 / 2;
            pageContext.setAttribute("result", x);
        %>
        <p>10 / 2 = ${pageScope.result}</p>
    </c:catch>
    <c:if test="${err != null}">
        <p>Error: <c:out value="${err.message}"/></p>
    </c:if>
</div>

<jsp:include page="/WEB-INF/fragments/footer.jsp"/>
