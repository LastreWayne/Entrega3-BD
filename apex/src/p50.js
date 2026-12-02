// Página 50 - Mis reseñas (pasajero): RF1 escribir, RF2 editar, RF3 eliminar, RF5 ver las propias
var P = { pendientes: [], mias: [], editando: null };

function cargar() {
  WA.cargando('#wa-mias');
  return Promise.all([
    WA.datos('VIAJES_PASAJERO'),
    WA.api('GET', '/mongodb/resenas', { documento_pasajero: 'MIDOC', incluir_eliminadas: 'true' })
  ]).then(function (r) {
    P.mias = (r[1].resenas || []).sort(function (a, b) { return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion)); });
    var resenados = P.mias.map(function (x) { return String(x.idViaje); });
    // Solo se puede reseñar una vez cada viaje (aunque la reseña se haya eliminado)
    P.pendientes = r[0].filter(function (v) { return resenados.indexOf(String(v.id_viaje)) < 0; });
    $('#wa-viaje').html(P.pendientes.length
      ? P.pendientes.map(function (v, i) {
          return '<option value="' + i + '">Viaje ' + v.id_viaje + ' · ' + WA.e(v.fecha) + ' · ' + WA.e(v.conductor_nombre) + ' · ' + WA.e(v.ruta) + '</option>';
        }).join('')
      : '<option value="">No tienes viajes completados pendientes por reseñar</option>');
    $('#wa-publicar').prop('disabled', !P.pendientes.length);
    pintarMias();
  }).catch(function (e) { $('#wa-mias').html(''); WA.err(e); });
}

function pintarMias() {
  $('#wa-mias').html(WA.tabla([
    ['Viaje', function (r) { return WA.e(r.idViaje); }],
    ['Conductor', function (r) { return WA.e(r.nombreConductor || r.documentoConductor); }],
    ['Fecha', function (r) { return WA.fecha(r.fechaCreacion); }],
    ['Calificación', function (r) { return WA.est(r.estrellas); }],
    ['Comentario', function (r) {
      return WA.e(r.comentario) + (r.respuestaConductor
        ? '<div class="wa-resp"><b>Respuesta del conductor:</b> ' + WA.e(r.respuestaConductor) + '</div>' : '');
    }],
    ['¿Respondida?', function (r) { return r.respuestaConductor ? 'Sí' : 'No'; }],
    ['Estado', function (r) { return WA.chip(r.estado) + (r.eliminadaPor ? '<div class="wa-sub">por ' + WA.e(r.eliminadaPor) + '</div>' : ''); }],
    ['', function (r, i) {
      return r.estado === 'eliminada' ? '' :
        '<button type="button" class="t-Button t-Button--small wa-btn-editar" data-i="' + i + '">Editar</button>' +
        '<button type="button" class="t-Button t-Button--small t-Button--danger wa-btn-eliminar" data-i="' + i + '">Eliminar</button>';
    }]
  ], P.mias, 'Aún no has escrito reseñas.'));
}

function init() {
  $('#wa-publicar').on('click', function () {
    var v = P.pendientes[$('#wa-viaje').val()];
    if (!v) { return; }
    WA.ocupado(this, WA.api('POST', '/mongodb/resenas/crear', {
      documento_conductor: v.conductor_documento,
      documento_pasajero: 'MIDOC',
      id_viaje: v.id_viaje,
      estrellas: $('#wa-estrellas').val(),
      comentario: $('#wa-comentario').val()
    })).then(function () {
      $('#wa-comentario').val('');
      WA.ok('Reseña publicada.');
      return cargar();
    }).catch(WA.err);
  });

  $('#wa-mias').on('click', '.wa-btn-editar', function () {
    var r = P.mias[$(this).data('i')];
    P.editando = r;
    $('#wa-editar-titulo').text('· viaje ' + r.idViaje);
    $('#wa-editar-estrellas').val(String(r.estrellas));
    $('#wa-editar-comentario').val(r.comentario || '');
    $('#wa-editar').show()[0].scrollIntoView({ behavior: 'smooth', block: 'center' });
  });

  $('#wa-cancelar').on('click', function () { P.editando = null; $('#wa-editar').hide(); });

  $('#wa-guardar').on('click', function () {
    var r = P.editando;
    if (!r) { return; }
    WA.ocupado(this, WA.api('POST', '/mongodb/resenas/editar', {
      documento_pasajero: 'MIDOC',
      id_viaje: r.idViaje,
      estrellas: $('#wa-editar-estrellas').val(),
      comentario: $('#wa-editar-comentario').val()
    })).then(function () {
      $('#wa-editar').hide();
      P.editando = null;
      WA.ok('Reseña actualizada.');
      return cargar();
    }).catch(WA.err);
  });

  $('#wa-mias').on('click', '.wa-btn-eliminar', function () {
    var r = P.mias[$(this).data('i')];
    apex.message.confirm('¿Eliminar tu reseña del viaje ' + r.idViaje + '? Dejará de ser visible para los demás.', function (ok) {
      if (!ok) { return; }
      WA.api('POST', '/mongodb/resenas/eliminar-pasajero', { documento_pasajero: 'MIDOC', id_viaje: r.idViaje })
        .then(function () { WA.ok('Reseña eliminada.'); return cargar(); })
        .catch(WA.err);
    });
  });

  cargar();
}
