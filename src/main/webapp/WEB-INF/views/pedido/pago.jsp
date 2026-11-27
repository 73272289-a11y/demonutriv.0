<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pago del pedido - Nutribubble</title>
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
<h1>Pago del pedido</h1>
<h2>Resumen</h2>
<ul>
    <c:forEach items="${resumen}" var="linea"><li>${linea}</li></c:forEach>
</ul>
<p>Total a pagar: <b>S/ ${total}</b></p>

<form action="${pageContext.request.contextPath}/pedido/complementos" method="post">
    <c:forEach items="${paramValues.idProducto}" var="v"><input type="hidden" name="idProducto" value="<c:out value="${v}"/>"></c:forEach>
    <c:forEach items="${paramValues.cantidad}" var="v"><input type="hidden" name="cantidad" value="<c:out value="${v}"/>"></c:forEach>
    <input type="hidden" name="clienteNombre" value="<c:out value="${param.clienteNombre}"/>">
    <input type="hidden" name="clienteTelefono" value="<c:out value="${param.clienteTelefono}"/>">
    <input type="hidden" name="clienteDireccion" value="<c:out value="${param.clienteDireccion}"/>">
    <label>Método de pago</label>
    <select name="idMetodoPago" required>
        <c:forEach items="${metodos}" var="m">
            <option value="${m.id}" ${param.idMetodoPago == m.id ? 'selected' : ''}>${m.nombre} - ${m.numero}</option>
        </c:forEach>
    </select>
    <label>N.° de operación</label>
    <input type="text" name="comprobante" required>

    <button type="submit">Siguiente</button>
</form>
</div>
</body>
</html>
