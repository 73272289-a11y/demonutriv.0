<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Complementos del pedido - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
</head>
<body>
<div class="menu">
    <b>Nutribubble</b>
    <a href="${pageContext.request.contextPath}/catalogo">Catálogo</a>
    <a href="${pageContext.request.contextPath}/pedido/nuevo">Hacer pedido</a>
    <a href="${pageContext.request.contextPath}/pedido/seguimiento">Seguir mi pedido</a>
    <a href="${pageContext.request.contextPath}/publicidad">Conoce lo que comes</a>
    <a href="${pageContext.request.contextPath}/contacto">Contacto</a>
    <a href="${pageContext.request.contextPath}/login">Ingresar</a>
</div>
<div class="caja">
<h1>Complementos</h1>
<p>Elija si desea cubiertos, servilletas o sorbetes con su pedido. Esta opción es opcional.</p>

<form action="${pageContext.request.contextPath}/pedido/registrar" method="post">
    <c:forEach items="${paramValues.idProducto}" var="v"><input type="hidden" name="idProducto" value="<c:out value="${v}"/>"></c:forEach>
    <c:forEach items="${paramValues.cantidad}" var="v"><input type="hidden" name="cantidad" value="<c:out value="${v}"/>"></c:forEach>
    <input type="hidden" name="clienteNombre" value="<c:out value="${param.clienteNombre}"/>">
    <input type="hidden" name="clienteTelefono" value="<c:out value="${param.clienteTelefono}"/>">
    <input type="hidden" name="clienteDireccion" value="<c:out value="${param.clienteDireccion}"/>">
    <input type="hidden" name="idMetodoPago" value="<c:out value="${param.idMetodoPago}"/>">
    <input type="hidden" name="comprobante" value="<c:out value="${param.comprobante}"/>">

    <c:forEach items="${complementos}" var="k">
        <label class="opcion"><input type="radio" name="idKitCubiertos" value="${k.id}"> <c:out value="${k.opcion}"/></label>
    </c:forEach>

    <button type="submit">Enviar pedido</button>
</form>
</div>
</body>
</html>
