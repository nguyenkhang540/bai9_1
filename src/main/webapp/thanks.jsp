<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thanks</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
<h1>Thanks for joining</h1>

<p>Thank you,
    <strong><c:out value="${user.firstName}"/></strong>
    <strong><c:out value="${user.lastName}"/></strong>.
</p>
<p>We will send updates to:
    <strong><c:out value="${user.email}"/></strong>
</p>

<p><a href="index.jsp">Back</a></p>
</body>
</html>
