// Página 55 - Tablero de reputación del conductor (RFA1)
var MESES = ['', 'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];

function kpi(titulo, valor) { return '<div class="wa-kpi"><span>' + titulo + '</span><b>' + valor + '</b></div>'; }

function ver() {
  var desde = $('#wa-desde').val(), hasta = $('#wa-hasta').val();
  if (!desde || !hasta) { WA.err('Indique las dos fechas.'); return; }
  if (desde > hasta) { WA.err('La fecha inicial no puede ser posterior a la final.'); return; }
  WA.cargando('#wa-kpis');
  $('#wa-dist, #wa-evol').html('');
  WA.ocupado('#wa-ver', WA.api('GET', '/mongodb/consultas/rfa1', { documento_conductor: 'MIDOC', fecha_inicio: desde, fecha_fin: hasta }))
    .then(function (r) {
      var s = (r.resumen || [])[0] || {};
      $('#wa-kpis').html(
        kpi('Calificación promedio', WA.num(s.promedio) + ' ' + WA.est(s.promedio)) +
        kpi('Reseñas recibidas', s.totalResenas || 0) +
        kpi('% respondidas', WA.num(s.porcentajeRespondidas || 0, 1) + ' %') +
        kpi('Públicas', s.publicas || 0) +
        kpi('Destacadas', s.destacadas || 0) +
        kpi('Eliminadas por mí', s.eliminadasPorConductor || 0) +
        kpi('Eliminadas por el pasajero', s.eliminadasPorPasajero || 0));
      var dist = r.distribucionEstrellas || [];
      var max = Math.max.apply(null, dist.map(function (d) { return d.cantidad; }).concat([1]));
      var porEstrella = [5, 4, 3, 2, 1].map(function (n) {
        var d = dist.filter(function (x) { return Number(x.estrellas) === n; })[0];
        return { estrellas: n, cantidad: d ? d.cantidad : 0 };
      });
      $('#wa-dist').html(WA.tabla([
        ['Estrellas', function (x) { return WA.est(x.estrellas); }],
        ['', function (x) { return WA.barra(x.cantidad, max); }],
        ['Reseñas', function (x) { return x.cantidad; }]
      ], porEstrella));
      var ev = (r.evolucionMensual || []).sort(function (a, b) { return (a.anio - b.anio) || (a.mes - b.mes); });
      $('#wa-evol').html(WA.tabla([
        ['Mes', function (x) { return (MESES[x.mes] || x.mes) + ' ' + x.anio; }],
        ['Promedio', function (x) { return WA.num(x.promedio); }],
        ['', function (x) { return WA.barra(x.promedio, 5); }],
        ['Reseñas', function (x) { return x.cantidad; }]
      ], ev, 'Sin reseñas en el periodo.'));
    }).catch(function (e) { $('#wa-kpis').html(''); WA.err(e); });
}

function init() {
  var hoy = WA.hoy();
  $('#wa-desde').val(hoy.slice(0, 4) + '-01-01');
  $('#wa-hasta').val(hoy);
  $('#wa-ver').on('click', ver);
  ver();
}
