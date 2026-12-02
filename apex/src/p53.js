// Página 53 - Calificar pasajeros (RF6): una calificación por pasajero y viaje completado
var P = { pendientes: [], dadas: [] };

function cargar() {
  WA.cargando('#wa-dadas');
  return Promise.all([
    WA.datos('PASAJEROS_CONDUCTOR'),
    WA.api('GET', '/mongodb/calificaciones', { documento_conductor: 'MIDOC' })
  ]).then(function (r) {
    P.dadas = (r[1].calificaciones || []).sort(function (a, b) { return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion)); });
    var hechas = P.dadas.map(function (c) { return c.idViaje + '|' + c.documentoPasajero; });
    P.pendientes = r[0].filter(function (p) { return hechas.indexOf(p.id_viaje + '|' + p.pasajero_documento) < 0; });
    $('#wa-par').html(P.pendientes.length
      ? P.pendientes.map(function (p, i) {
          return '<option value="' + i + '">' + WA.e(p.pasajero_nombre) + ' · viaje ' + p.id_viaje + ' · ' + WA.e(p.fecha) + '</option>';
        }).join('')
      : '<option value="">No tienes pasajeros pendientes por calificar</option>');
    $('#wa-calificar').prop('disabled', !P.pendientes.length);
    $('#wa-dadas').html(WA.tabla([
      ['Viaje', function (c) { return WA.e(c.idViaje); }],
      ['Pasajero', function (c) { return WA.nombre(c.documentoPasajero); }],
      ['Fecha', function (c) { return WA.fecha(c.fechaCreacion); }],
      ['Calificación', function (c) { return WA.est(c.estrellas); }],
      ['Comentario', function (c) { return WA.e(c.comentario || '—'); }]
    ], P.dadas, 'Aún no has calificado pasajeros.'));
    perfil();
  }).catch(function (e) { $('#wa-dadas').html(''); WA.err(e); });
}

// Las calificaciones recibidas por un pasajero son visibles para los conductores
function perfil() {
  var p = P.pendientes[$('#wa-par').val()];
  if (!p) { $('#wa-perfil').html('<div class="wa-vacio">Seleccione un pasajero.</div>'); return; }
  WA.cargando('#wa-perfil');
  WA.api('GET', '/mongodb/calificaciones', { documento_pasajero: p.pasajero_documento }).then(function (r) {
    var c = r.calificaciones || [];
    var prom = c.length ? c.reduce(function (s, x) { return s + Number(x.estrellas); }, 0) / c.length : null;
    $('#wa-perfil').html('<div class="wa-resumen"><b>' + WA.e(p.pasajero_nombre) + '</b> · ' +
      (c.length ? WA.est(prom) + ' ' + WA.num(prom) + ' de 5 · ' + c.length + ' calificación(es) recibidas' : 'sin calificaciones todavía') +
      '</div>' + (c.length ? WA.tabla([
        ['Fecha', function (x) { return WA.fecha(x.fechaCreacion); }],
        ['Conductor', function (x) { return WA.nombre(x.documentoConductor); }],
        ['Calificación', function (x) { return WA.est(x.estrellas); }],
        ['Comentario', function (x) { return WA.e(x.comentario || '—'); }]
      ], c.slice(0, 10)) : ''));
  }).catch(function (e) { $('#wa-perfil').html(''); WA.err(e); });
}

function init() {
  $('#wa-par').on('change', perfil);
  $('#wa-calificar').on('click', function () {
    var p = P.pendientes[$('#wa-par').val()];
    if (!p) { return; }
    WA.ocupado(this, WA.api('POST', '/mongodb/calificaciones/crear', {
      documento_conductor: 'MIDOC',
      documento_pasajero: p.pasajero_documento,
      id_viaje: p.id_viaje,
      estrellas: $('#wa-estrellas').val(),
      comentario: $.trim($('#wa-comentario').val())
    })).then(function () {
      $('#wa-comentario').val('');
      WA.ok('Calificación registrada.');
      return cargar();
    }).catch(WA.err);
  });
  WA.cargarNombres().catch(function () {}).then(cargar);
}
