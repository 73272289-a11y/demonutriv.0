<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Métricas - Nutribubble</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/metricas.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/menu-admin.jsp"/>
<div class="caja">

    <h1>Métricas</h1>

    <section class="indicadores">
        <div class="indicador">
            <span>Ventas entregadas</span>
            <strong>S/ ${resumen.ventas}</strong>
        </div>
        <div class="indicador">
            <span>Pedidos registrados</span>
            <strong>${resumen.pedidos}</strong>
        </div>
        <div class="indicador">
            <span>Pedidos entregados</span>
            <strong>${resumen.entregados}</strong>
        </div>
        <div class="indicador">
            <span>Ticket promedio</span>
            <strong>S/ ${resumen.ticketPromedio}</strong>
        </div>
    </section>

    <c:if test="${empty serie}">
        <p class="vacio">Todavía no hay pedidos registrados.</p>
    </c:if>

    <c:if test="${not empty serie}">
        <div class="graficos">
            <div class="grafico">
                <h3>Pedidos por Día</h3>
                <div class="lienzo"><canvas id="graficoPedidos"></canvas></div>
            </div>
            <div class="grafico">
                <h3>Ventas por Día (S/)</h3>
                <div class="lienzo"><canvas id="graficoVentas"></canvas></div>
            </div>
            <div class="grafico">
                <h3>Platos Vendidos por Día</h3>
                <div class="lienzo"><canvas id="graficoPlatos"></canvas></div>
            </div>
            <div class="grafico">
                <h3>Entregas por Día</h3>
                <div class="lienzo"><canvas id="graficoEntregas"></canvas></div>
            </div>
            <div class="grafico centro">
                <h3>Bowls vs Bebidas vs Acompañamientos por Mes</h3>
                <div class="lienzo"><canvas id="graficoCategorias"></canvas></div>
            </div>
        </div>


        <script>
            window.METRICAS = {
                fechas:          [<c:forEach items="${serie}" var="d" varStatus="s">'${d.fechaTexto}'${s.last ? '' : ','}</c:forEach>],
                pedidos:         [<c:forEach items="${serie}" var="d" varStatus="s">${d.pedidos}${s.last ? '' : ','}</c:forEach>],
                entregados:      [<c:forEach items="${serie}" var="d" varStatus="s">${d.entregados}${s.last ? '' : ','}</c:forEach>],
                ventas:          [<c:forEach items="${serie}" var="d" varStatus="s">${d.ventas}${s.last ? '' : ','}</c:forEach>],
                platos:          [<c:forEach items="${serie}" var="d" varStatus="s">${d.platos}${s.last ? '' : ','}</c:forEach>],

                meses:           [<c:forEach items="${categorias}" var="m" varStatus="s">'${m.mesTexto}'${s.last ? '' : ','}</c:forEach>],
                bowls:           [<c:forEach items="${categorias}" var="m" varStatus="s">${m.bowls}${s.last ? '' : ','}</c:forEach>],
                bebidas:         [<c:forEach items="${categorias}" var="m" varStatus="s">${m.bebidas}${s.last ? '' : ','}</c:forEach>],
                acompanamientos: [<c:forEach items="${categorias}" var="m" varStatus="s">${m.acompanamientos}${s.last ? '' : ','}</c:forEach>]
            };
        </script>
        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.js"></script>
        <script src="${pageContext.request.contextPath}/js/metricas.js"></script>
    </c:if>

</div>
</body>
</html>