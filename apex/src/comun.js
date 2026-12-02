// Utilidades compartidas por las páginas de reseñas (se incluyen en cada página)
var WA = {
  api: function (metodo, ruta, params) {
    var q = WA.q(params || {});
    return apex.server.process('WA_API', { x01: metodo, x02: ruta + (q ? '?' + q : '') }, { dataType: 'json' })
      .then(function (r) {
        if (!r || !r.status || r.status >= 400) {
          var d = r && r.body;
          d = d && (d.detail || d.mensaje || d.error) || d;
          if (Array.isArray(d)) {
            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + ': ' + e.msg; }).join('; ');
          }
          throw new Error(typeof d === 'string' ? d : JSON.stringify(d));
        }
        return r.body;
      });
  },
  datos: function (tipo) {
    return apex.server.process('WA_DATOS', { x01: tipo }, { dataType: 'json' })
      .then(function (r) { return r.filas || []; });
  },
  q: function (o) {
    return Object.keys(o).filter(function (k) { return o[k] !== '' && o[k] != null; })
      .map(function (k) { return k + '=' + encodeURIComponent(o[k]); }).join('&');
  },
  e: function (s) { return apex.util.escapeHTML(s == null ? '' : String(s)); },
  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },
  err: function (x) {
    apex.message.hidePageSuccess && apex.message.hidePageSuccess();
    apex.message.clearErrors();
    apex.message.showErrors([{ type: 'error', location: 'page', message: (x && x.message) || String(x), unsafe: false }]);
  },
  fecha: function (s) { return s ? String(s).replace('T', ' ').slice(0, 16) : ''; },
  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },
  est: function (n) {
    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));
    return '<span class="wa-est" title="' + n + ' de 5">' + '★'.repeat(n) + '<span class="wa-est0">' + '★'.repeat(5 - n) + '</span></span>';
  },
  num: function (n, d) { return n == null || isNaN(n) ? '—' : Number(n).toFixed(d == null ? 2 : d); },
  chip: function (estado) { return '<span class="wa-chip ' + WA.e(estado) + '">' + WA.e(estado) + '</span>'; },
  tabla: function (cols, filas, vacio) {
    if (!filas || !filas.length) { return '<div class="wa-vacio">' + (vacio || 'Sin resultados.') + '</div>'; }
    return '<div class="wa-scroll"><table class="wa-t"><thead><tr>' +
      cols.map(function (c) { return '<th>' + c[0] + '</th>'; }).join('') + '</tr></thead><tbody>' +
      filas.map(function (f, i) { return '<tr>' + cols.map(function (c) { return '<td>' + c[1](f, i) + '</td>'; }).join('') + '</tr>'; }).join('') +
      '</tbody></table></div>';
  },
  barra: function (valor, max) {
    var p = max ? Math.round(100 * valor / max) : 0;
    return '<div class="wa-barra"><div style="width: ' + p + '%"></div></div>';
  },
  cargando: function (sel) { $(sel).html('<div class="wa-vacio">Cargando… (si la API estaba dormida puede tardar ~1 min)</div>'); },
  ocupado: function (btn, promesa) {
    var $b = $(btn).prop('disabled', true);
    return promesa.then(function (r) { $b.prop('disabled', false); return r; },
                        function (e) { $b.prop('disabled', false); throw e; });
  },
  nombres: {},
  cargarNombres: function () {
    return WA.datos('NOMBRES').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });
  },
  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + '<div class="wa-sub">' + WA.e(doc) + '</div>'; }
};
