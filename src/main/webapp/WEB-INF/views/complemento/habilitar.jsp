<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Habilitar complemento - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/menu-admin.jsp"/>
<div class="caja">
<h1>Habilitar complemento</h1>
<p>¿Habilitar el complemento <b>${complemento.opcion}</b>?</p>
<form action="${pageContext.request.contextPath}/complemento/habilitar" method="post">
    <input type="hidden" name="id" value="${complemento.id}">
    <button type="submit">Habilitar</button>
</form>
</div>
</body>
</html>
