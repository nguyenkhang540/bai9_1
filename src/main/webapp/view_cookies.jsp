<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Cookies</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
<h1>Your cookies</h1>
<ul>
    <c:forEach var="ck" items="${pageContext.request.cookies}">
        <c:if test="${ck.name ne 'ra_login'}">
            <li><strong><c:out value="${ck.name}"/></strong> =
                <c:out value="${ck.value}"/></li>
        </c:if>
    </c:forEach>

</ul>
<p><a href="index.jsp">Back</a></p>
</body>
</html>
