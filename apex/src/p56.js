// Página 56 - Tablero de reputación del pasajero (RFA2)
function kpi(titulo, valor) { return '<div class="wa-kpi"><span>' + titulo + '</span><b>' + valor + '</b></div>'; }

function ver() {
  var desde = $('#wa-desde').val(), hasta = $('#wa-hasta').val();
  if (!desde || !hasta) { WA.err('Indique las dos fechas.'); return; }
  if (desde > hasta) { WA.err('La fecha inicial no puede ser posterior a la final.'); return; }
  WA.cargando('#wa-escritas');
  $('#wa-recibidas').html('');
  WA.ocupado('#wa-ver', WA.api('GET', '/mongodb/consultas/rfa2', { documento_pasajero: 'MIDOC', fecha_inicio: desde, fecha_fin: hasta }))
    .then(function (r) {
      var e = (r.resenasEscritas || [])[0] || {};
      var c = (r.calificacionesRecibidas || [])[0] || {};
      $('#wa-escritas').html(
        kpi('Reseñas escritas', e.totalEscritas || 0) +
        kpi('Calificación promedio otorgada', e.totalEscritas ? WA.num(e.promedioDado) + ' ' + WA.est(e.promedioDado) : '—') +
        kpi('Con respuesta del conductor', (e.conRespuesta || 0) + ' (' + WA.num(e.porcentajeConRespuesta || 0, 1) + ' %)') +
        kpi('Públicas', e.publicas || 0) +
        kpi('Eliminadas por mí', e.eliminadasPorElPasajero || 0) +
        kpi('Eliminadas por el conductor', e.eliminadasPorElConductor || 0));
      $('#wa-recibidas').html(
        kpi('Calificaciones recibidas', c.totalRecibidas || 0) +
        kpi('Calificación promedio recibida', c.totalRecibidas ? WA.num(c.promedioRecibido) + ' ' + WA.est(c.promedioRecibido) : '—') +
        kpi('Con comentario', c.conComentario || 0));
    }).catch(function (x) { $('#wa-escritas').html(''); WA.err(x); });
}

function init() {
  var hoy = WA.hoy();
  $('#wa-desde').val(hoy.slice(0, 4) + '-01-01');
  $('#wa-hasta').val(hoy);
  $('#wa-ver').on('click', ver);
  ver();
}
