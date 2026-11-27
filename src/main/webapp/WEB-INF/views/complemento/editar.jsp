<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar complemento - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/menu-admin.jsp"/>
<div class="caja">
<h1>Actualizar complemento</h1>
<form action="${pageContext.request.contextPath}/complemento/actualizar" method="post">
    <input type="hidden" name="id" value="${complemento.id}">
    <label>Opción</label>
    <input type="text" name="opcion" value="<c:out value="${complemento.opcion}"/>" maxlength="100" required>
    <button type="submit">Guardar cambios</button>
</form>
</div>
</body>
</html>
