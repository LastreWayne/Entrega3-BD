// Página 52 - Reseñas recibidas (conductor): RF9 ver todas, RF7 responder, RF8 eliminar
var P = { resenas: [], vista: [], actual: null };

function cargar() {
  WA.cargando('#wa-lista');
  return WA.api('GET', '/mongodb/resenas', { documento_conductor: 'MIDOC', incluir_eliminadas: 'true' }).then(function (r) {
    P.resenas = r.resenas || [];
    pintar();
  }).catch(function (e) { $('#wa-lista').html(''); WA.err(e); });
}

function pintar() {
  var orden = $('#wa-orden').val(), filtro = $('#wa-filtro').val();
  P.vista = P.resenas.filter(function (r) {
    if (filtro === 'eliminada') { return r.estado === 'eliminada'; }
    if (filtro === 'sin') { return r.estado !== 'eliminada' && !r.respuestaConductor; }
    if (filtro === 'con') { return !!r.respuestaConductor; }
    return true;
  }).sort(function (a, b) {
    if (orden === 'calificacion' && a.estrellas !== b.estrellas) { return b.estrellas - a.estrellas; }
    if (orden === 'calificacion_asc' && a.estrellas !== b.estrellas) { return a.estrellas - b.estrellas; }
    return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion));
  });

  var visibles = P.resenas.filter(function (r) { return r.estado !== 'eliminada'; });
  var prom = visibles.length ? visibles.reduce(function (s, r) { return s + Number(r.estrellas); }, 0) / visibles.length : null;
  var resp = visibles.filter(function (r) { return r.respuestaConductor; }).length;
  $('#wa-resumen').html(P.resenas.length
    ? WA.est(prom) + ' <b>' + WA.num(prom) + '</b> de 5 · ' + visibles.length + ' visibles · ' +
      (P.resenas.length - visibles.length) + ' eliminadas · ' + resp + ' respondidas'
    : '');

  $('#wa-lista').html(WA.tabla([
    ['Viaje', function (r) { return WA.e(r.idViaje); }],
    ['Pasajero', function (r) { return WA.nombre(r.documentoPasajero); }],
    ['Fecha', function (r) { return WA.fecha(r.fechaCreacion); }],
    ['Calificación', function (r) { return WA.est(r.estrellas); }],
    ['Comentario', function (r) {
      return WA.e(r.comentario) + (r.respuestaConductor
        ? '<div class="wa-resp"><b>Tu respuesta:</b> ' + WA.e(r.respuestaConductor) + '</div>' : '');
    }],
    ['Respondida', function (r) { return r.respuestaConductor ? 'Sí' : 'No'; }],
    ['Estado', function (r) { return WA.chip(r.estado) + (r.eliminadaPor ? '<div class="wa-sub">por ' + WA.e(r.eliminadaPor) + '</div>' : ''); }],
    ['', function (r, i) {
      return r.estado === 'eliminada' ? '' :
        '<button type="button" class="t-Button t-Button--small wa-btn-responder" data-i="' + i + '">' +
          (r.respuestaConductor ? 'Editar respuesta' : 'Responder') + '</button>' +
        '<button type="button" class="t-Button t-Button--small t-Button--danger wa-btn-eliminar" data-i="' + i + '">Eliminar</button>';
    }]
  ], P.vista, 'No hay reseñas para mostrar.'));
}

function init() {
  $('#wa-orden, #wa-filtro').on('change', pintar);

  $('#wa-lista').on('click', '.wa-btn-responder', function () {
    var r = P.vista[$(this).data('i')];
    P.actual = r;
    $('#wa-responder-titulo').text('· viaje ' + r.idViaje);
    $('#wa-responder-original').text('“' + (r.comentario || '') + '”');
    $('#wa-respuesta').val(r.respuestaConductor || '');
    $('#wa-responder').show()[0].scrollIntoView({ behavior: 'smooth', block: 'center' });
  });

  $('#wa-cancelar').on('click', function () { P.actual = null; $('#wa-responder').hide(); });

  $('#wa-enviar').on('click', function () {
    var r = P.actual, texto = $.trim($('#wa-respuesta').val());
    if (!r) { return; }
    if (!texto) { WA.err('Escriba la respuesta.'); return; }
    WA.ocupado(this, WA.api('POST', '/mongodb/resenas/responder', {
      documento_conductor: 'MIDOC',
      documento_pasajero: r.documentoPasajero,
      id_viaje: r.idViaje,
      respuesta: texto
    })).then(function () {
      $('#wa-responder').hide();
      P.actual = null;
      WA.ok('Respuesta publicada.');
      return cargar();
    }).catch(WA.err);
  });

  $('#wa-lista').on('click', '.wa-btn-eliminar', function () {
    var r = P.vista[$(this).data('i')];
    apex.message.confirm('¿Eliminar la reseña del viaje ' + r.idViaje + '? Solo debe hacerse si es ofensiva o falsa. Quedará registrada como eliminada por el conductor.', function (ok) {
      if (!ok) { return; }
      WA.api('POST', '/mongodb/resenas/eliminar', {
        documento_conductor: 'MIDOC', documento_pasajero: r.documentoPasajero, id_viaje: r.idViaje
      }).then(function () { WA.ok('Reseña eliminada.'); return cargar(); }).catch(WA.err);
    });
  });

  WA.cargarNombres().catch(function () {}).then(cargar);
}
