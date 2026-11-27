<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Complementos - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/menu-admin.jsp"/>
<div class="caja">
<h1>Complementos</h1>
<c:if test="${param.error == 'asociados'}"><p class="error">No se pudo eliminar: el complemento tiene pedidos registrados. Puede deshabilitarlo según el stock.</p></c:if>
<a class="boton" href="${pageContext.request.contextPath}/complemento/nuevo">Nuevo complemento</a>
<table>
    <tr><th>ID</th><th>Opción</th><th>Estado</th><th>Acciones</th></tr>
    <c:forEach items="${complementos}" var="m">
        <tr>
            <td>${m.id}</td>
            <td><c:out value="${m.opcion}"/></td>
            <td>${m.activo ? 'Activo' : 'Deshabilitado'}</td>
            <td>
                <a href="${pageContext.request.contextPath}/complemento/editar?id=${m.id}">Editar</a>
                <c:if test="${m.activo}"><a href="${pageContext.request.contextPath}/complemento/deshabilitar?id=${m.id}">Deshabilitar</a></c:if>
                <c:if test="${!m.activo}"><a href="${pageContext.request.contextPath}/complemento/habilitar?id=${m.id}">Habilitar</a></c:if>
                <a href="${pageContext.request.contextPath}/complemento/eliminar?id=${m.id}">Eliminar</a>
            </td>
        </tr>
    </c:forEach>
</table>
</div>
</body>
</html>
