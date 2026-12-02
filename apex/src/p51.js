// Página 51 - Reseñas de un conductor (RF4): públicas, ordenadas por fecha o utilidad, paginadas
var P = { resenas: [], pagina: 1 };

function buscar() {
  var doc = $('#wa-conductor').val();
  if (!doc) { return; }
  WA.cargando('#wa-lista');
  $('#wa-resumen').html('');
  WA.api('GET', '/mongodb/resenas', { documento_conductor: doc }).then(function (r) {
    // Solo reseñas visibles (la API ya excluye las eliminadas)
    P.resenas = (r.resenas || []).filter(function (x) { return x.estado === 'publicada' || x.estado === 'destacada'; });
    P.pagina = 1;
    pintar();
  }).catch(function (e) { $('#wa-lista').html(''); WA.err(e); });
}

function pintar() {
  var orden = $('#wa-orden').val();
  var tam = Number($('#wa-tam').val());
  var lista = P.resenas.slice().sort(function (a, b) {
    if (orden === 'utilidad' && (b.votosUtiles || 0) !== (a.votosUtiles || 0)) { return (b.votosUtiles || 0) - (a.votosUtiles || 0); }
    return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion));
  });
  var paginas = Math.max(1, Math.ceil(lista.length / tam));
  P.pagina = Math.min(Math.max(1, P.pagina), paginas);
  var prom = lista.length ? lista.reduce(function (s, x) { return s + Number(x.estrellas); }, 0) / lista.length : null;

  $('#wa-resumen').html(lista.length
    ? '<b>' + WA.e($('#wa-conductor')[0].selectedOptions[0].text) + '</b> · ' + WA.est(prom) + ' ' + WA.num(prom) +
      ' de 5 · ' + lista.length + ' reseña(s) públicas'
    : '');
  $('#wa-lista').html(WA.tabla([
    ['Fecha', function (r) { return WA.fecha(r.fechaCreacion); }],
    ['Calificación', function (r) { return WA.est(r.estrellas); }],
    ['Comentario', function (r) {
      return (r.estado === 'destacada' ? WA.chip('destacada') + ' ' : '') + WA.e(r.comentario) +
        (r.respuestaConductor ? '<div class="wa-resp"><b>Respuesta del conductor:</b> ' + WA.e(r.respuestaConductor) + '</div>' : '');
    }],
    ['Viaje', function (r) { return WA.e(r.idViaje); }],
    ['Votos útiles', function (r) { return WA.e(r.votosUtiles || 0); }]
  ], lista.slice((P.pagina - 1) * tam, P.pagina * tam),
     $('#wa-conductor').val() ? 'Este conductor no tiene reseñas públicas.' : 'Seleccione un conductor para ver sus reseñas.'));
  $('#wa-pagina').text('Página ' + P.pagina + ' de ' + paginas);
  $('#wa-ant').prop('disabled', P.pagina <= 1);
  $('#wa-sig').prop('disabled', P.pagina >= paginas);
}

function init() {
  WA.datos('CONDUCTORES').then(function (f) {
    $('#wa-conductor').html('<option value="">Seleccione un conductor…</option>' + f.map(function (c) {
      return '<option value="' + WA.e(c.documento) + '">' + WA.e(c.nombre) + ' (' + WA.e(c.documento) + ')</option>';
    }).join(''));
  }).catch(WA.err);
  $('#wa-conductor').on('change', buscar);
  $('#wa-orden').on('change', function () { P.pagina = 1; pintar(); });
  $('#wa-tam').on('change', function () { P.pagina = 1; pintar(); });
  $('#wa-ant').on('click', function () { P.pagina--; pintar(); });
  $('#wa-sig').on('click', function () { P.pagina++; pintar(); });
  pintar();
}
