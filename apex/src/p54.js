// Página 54 - Consultas de reseñas: RFC1, RFC2, RFC3
var MESES = ['', 'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'];

function opciones(sel, filas, valor, texto, primera) {
  $(sel).html((primera ? '<option value="">' + primera + '</option>' : '') + filas.map(function (f) {
    return '<option value="' + WA.e(f[valor]) + '">' + WA.e(texto(f)) + '</option>';
  }).join(''));
}

function rfc1() {
  var desde = $('#wa-c1-desde').val(), hasta = $('#wa-c1-hasta').val();
  if (!desde || !hasta) { WA.err('Indique las dos fechas.'); return; }
  if (desde > hasta) { WA.err('La fecha inicial no puede ser posterior a la final.'); return; }
  WA.cargando('#wa-r1');
  WA.ocupado('#wa-c1', WA.api('GET', '/mongodb/consultas/rfc1', { fecha_inicio: desde, fecha_fin: hasta, zona: $('#wa-c1-zona').val() }))
    .then(function (r) {
      $('#wa-r1').html(WA.tabla([
        ['#', function (x, i) { return i + 1; }],
        ['Conductor', function (x) { return WA.e(x.nombreConductor) + '<div class="wa-sub">' + WA.e(x.documentoConductor) + '</div>'; }],
        ['Promedio', function (x) { return WA.est(x.promedio) + ' ' + WA.num(x.promedio); }],
        ['Reseñas', function (x) { return WA.e(x.totalResenas); }],
        ['Viajes completados', function (x) { return WA.e(x.viajesCompletados); }]
      ], r.resultados || [], 'No hay reseñas en ese periodo.'));
    }).catch(function (e) { $('#wa-r1').html(''); WA.err(e); });
}

function rfc2() {
  var doc = $('#wa-c2-conductor').val(), anio = $('#wa-c2-anio').val();
  if (!doc || !anio) { WA.err('Seleccione el conductor y el año.'); return; }
  WA.cargando('#wa-r2');
  WA.ocupado('#wa-c2', WA.api('GET', '/mongodb/consultas/rfc2', { documento_conductor: doc, anio: anio }))
    .then(function (r) {
      var f = (r.resultados || []).sort(function (a, b) { return a.mes - b.mes; });
      $('#wa-r2').html(WA.tabla([
        ['Mes', function (x) { return MESES[x.mes] || x.mes; }],
        ['Promedio', function (x) { return WA.num(x.promedio); }],
        ['', function (x) { return WA.barra(x.promedio, 5); }],
        ['Reseñas', function (x) { return WA.e(x.totalResenas); }]
      ], f, 'El conductor no tiene reseñas en ese año.'));
    }).catch(function (e) { $('#wa-r2').html(''); WA.err(e); });
}

function rfc3() {
  var u = $('#wa-c3-universidad').val();
  if (!u) { WA.err('Seleccione una universidad.'); return; }
  WA.cargando('#wa-r3');
  WA.ocupado('#wa-c3', WA.api('GET', '/mongodb/consultas/rfc3', { universidad: u }))
    .then(function (r) {
      $('#wa-r3').html(WA.tabla([
        ['Conductor', function (x) { return WA.e(x.nombreConductor) + '<div class="wa-sub">' + WA.e(x.documentoConductor) + '</div>'; }],
        ['Zonas', function (x) { return WA.e((x.zonas || []).join(', ')); }],
        ['Promedio', function (x) { return WA.num(x.promedio); }],
        ['Promedio zonal', function (x) { return WA.num(x.promedioZonal); }],
        ['Diferencia', function (x) { return WA.num(x.diferencia); }],
        ['Reseñas', function (x) { return WA.e(x.totalResenas); }],
        ['% respondidas', function (x) { return WA.num(x.porcentajeRespondidas, 1) + ' %'; }],
        ['Comparación', function (x) {
          var debajo = /debajo/i.test(x.comparacion || '');
          return '<span class="wa-chip' + (debajo ? ' eliminada' : '') + '">' + WA.e(x.comparacion) + '</span>';
        }]
      ], r.resultados || [], 'No hay conductores con reseñas en esa universidad.'));
    }).catch(function (e) { $('#wa-r3').html(''); WA.err(e); });
}

function init() {
  var hoy = WA.hoy();
  $('#wa-c1-desde').val(hoy.slice(0, 4) + '-01-01');
  $('#wa-c1-hasta').val(hoy);
  $('#wa-c2-anio').val(hoy.slice(0, 4));
  WA.datos('LOCALIDADES').then(function (f) { opciones('#wa-c1-zona', f, 'nombre', function (x) { return x.nombre; }, 'Todas las zonas'); }).catch(WA.err);
  WA.datos('CONDUCTORES').then(function (f) {
    opciones('#wa-c2-conductor', f, 'documento', function (x) { return x.nombre + ' (' + x.documento + ')'; }, 'Seleccione…');
  }).catch(WA.err);
  WA.datos('UNIVERSIDADES').then(function (f) { opciones('#wa-c3-universidad', f, 'nombre', function (x) { return x.nombre; }, 'Seleccione…'); }).catch(WA.err);
  $('#wa-c1').on('click', rfc1);
  $('#wa-c2').on('click', rfc2);
  $('#wa-c3').on('click', rfc3);
}
