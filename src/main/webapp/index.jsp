<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Email List</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>

<!-- Hiện lời chào nếu cookie firstName có giá trị -->
<c:if test="${not empty cookie.firstName.value}">
    <p class="welcome">Welcome back,
        <strong><c:out value="${cookie.firstName.value}"/></strong>!</p>
</c:if>

<h1>Join our email list</h1>
<form action="<c:url value='/emailList'/>" method="post">
    <label>First name</label>
    <input name="firstName" value="<c:out value='${param.firstName}'/>"><br>

    <label>Last name</label>
    <input name="lastName" value="<c:out value='${param.lastName}'/>"><br>

    <label>Email</label>
    <input name="email" value="<c:out value='${param.email}'/>"><br>

    <button type="submit">Subscribe</button>
</form>

<p><a href="view_cookies.jsp">View cookies</a></p>
</body>
</html>
