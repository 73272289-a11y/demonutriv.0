<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nuevo complemento - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/menu-admin.jsp"/>
<div class="caja">
<h1>Registrar complemento</h1>
<form action="${pageContext.request.contextPath}/complemento/guardar" method="post">
    <label>Opción</label>
    <input type="text" name="opcion" maxlength="100" placeholder="Ejemplo: Solo servilletas adicionales" required>
    <button type="submit">Guardar</button>
</form>
</div>
</body>
</html>
