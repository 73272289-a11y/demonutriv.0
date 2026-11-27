(function () {
    const d = window.METRICAS;
    if (!d) return;

    const opciones = {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { labels: { usePointStyle: true } } },
        scales: { y: { beginAtZero: true, ticks: { precision: 0 } } }
    };

    function crearSerie(etiqueta, datos, color, relleno) {
        return {
            label: etiqueta,
            data: datos,
            borderColor: color,
            backgroundColor: relleno,
            fill: true,
            tension: 0.4,
            pointRadius: 5,
            borderWidth: 3
        };
    }

    function graficoLinea(idCanvas, etiquetas, series) {
        new Chart(document.getElementById(idCanvas), {
            type: 'line',
            data: { labels: etiquetas, datasets: series },
            options: opciones
        });
    }

    graficoLinea('graficoPedidos',  d.fechas, [crearSerie('Total Pedidos',   d.pedidos,    '#5470c6', 'rgba(84, 112, 198, 0.15)')]);
    graficoLinea('graficoVentas',   d.fechas, [crearSerie('Ventas (S/)',     d.ventas,     '#2e7d32', 'rgba(46, 125, 50, 0.15)')]);
    graficoLinea('graficoPlatos',   d.fechas, [crearSerie('Platos vendidos', d.platos,     '#fac858', 'rgba(250, 200, 88, 0.2)')]);
    graficoLinea('graficoEntregas', d.fechas, [crearSerie('Entregas',        d.entregados, '#73c0de', 'rgba(115, 192, 222, 0.18)')]);

    graficoLinea('graficoCategorias', d.meses, [
        crearSerie('Bowls',           d.bowls,           '#2e7d32', 'rgba(46, 125, 50, 0.12)'),
        crearSerie('Bebidas',         d.bebidas,         '#73c0de', 'rgba(115, 192, 222, 0.15)'),
        crearSerie('Acompañamientos', d.acompanamientos, '#ee6666', 'rgba(238, 102, 102, 0.12)')
    ]);
})();