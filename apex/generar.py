"""Genera apex/02_instalar_paginas.sql a partir de apex/src/.

Uso: python3 apex/generar.py
El script resultante crea (o recrea) en la app 11472:
  - procesos On-Demand WA_API y WA_DATOS (llaman a wa_pkg, ver 01_wa_pkg.sql)
  - páginas 50-56 (una región HTML + JS de página cada una)
  - entradas del menú de navegación
Los IDs internos del workspace se escriben como marcadores #WS#, #PAGE_TPL#, #REG_TPL#,
#AUTH_CONDUCTOR#, #AUTH_PASAJERO#, #NAV_MENU#; se reemplazan antes de ejecutar
(App Builder > la app > exportar página 33 para verlos, o consultar las vistas APEX_*).
"""
import re
from pathlib import Path

RAIZ = Path(__file__).parent
SRC = RAIZ / "src"
BASE_ID = 7319202612010000  # base de IDs propios (deben ser únicos en la instancia)

PAGINAS = [
    # id, nombre, alias, autorización, icono, secuencia menú
    (50, "Mis reseñas", "MIS-RESENAS", "PASAJERO", "fa-pencil-square-o", 85),
    (51, "Reseñas de conductores", "RESENAS-CONDUCTORES", None, "fa-star", 22),
    (52, "Reseñas recibidas", "RESENAS-RECIBIDAS", "CONDUCTOR", "fa-comments", 72),
    (53, "Calificar pasajeros", "CALIFICAR-PASAJEROS", "CONDUCTOR", "fa-thumbs-o-up", 74),
    (54, "Consultas de reseñas", "CONSULTAS-RESENAS", None, "fa-search-plus", 76),
    (55, "Reputación del conductor", "REPUTACION-CONDUCTOR", "CONDUCTOR", "fa-line-chart", 78),
    (56, "Reputación del pasajero", "REPUTACION-PASAJERO", "PASAJERO", "fa-line-chart", 95),
]


def lit(texto: str) -> str:
    """Convierte un texto en wwv_flow_string.join(wwv_flow_t_varchar2(...)) línea por línea."""
    lineas = texto.rstrip("\n").split("\n")
    partes = []
    for l in lineas:
        assert "~'" not in l, l
        partes.append("q'~" + l + "~'")
    return "wwv_flow_string.join(wwv_flow_t_varchar2(\n" + ",\n".join(partes) + "))"


def sin_binds(texto: str) -> str:
    # SQL Commands interpreta ":nombre" como variable bind; se evita dejando un espacio
    return re.sub(r":(?=[A-Za-z_])", ": ", texto)


def main():
    comun_js = (SRC / "comun.js").read_text()
    css = (SRC / "comun.css").read_text()
    out = []
    out.append("""-- Generado por apex/generar.py. No editar a mano.
begin
wwv_flow_imp.component_begin(
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>#WS#
,p_default_application_id=>11472
,p_default_id_offset=>0
,p_default_owner=>'WKSP_ENTREGA2FBD'
);
""")
    n = 0

    def nid():
        nonlocal n
        n += 1
        return f"wwv_flow_imp.id({BASE_ID + n})"

    # Procesos de aplicación On-Demand
    for nombre, cuerpo in (("WA_API", "wa_pkg.api;"), ("WA_DATOS", "wa_pkg.datos;")):
        out.append(f"""wwv_flow_imp_shared.create_flow_process(
 p_id=>{nid()}
,p_process_sequence=>1
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'{nombre}'
,p_process_sql_clob=>'{cuerpo}'
,p_process_clob_language=>'PLSQL'
,p_security_scheme=>'MUST_NOT_BE_PUBLIC_USER'
);
""")

    for pid, nombre, alias, auth, icono, seq in PAGINAS:
        html = sin_binds((SRC / f"p{pid}.html").read_text())
        js = sin_binds(comun_js + "\n" + (SRC / f"p{pid}.js").read_text())
        rol = f"\n,p_required_role=>wwv_flow_imp.id(#AUTH_{auth}#)" if auth else ""
        out.append(f"""wwv_flow_imp_page.create_page(
 p_id=>{pid}
,p_name=>'{nombre}'
,p_alias=>'{alias}'
,p_step_title=>'{nombre}'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>#PAGE_TPL#
,p_page_template_options=>'#DEFAULT#'{rol}
,p_protection_level=>'C'
,p_javascript_code=>{lit(js)}
,p_javascript_code_onload=>'init();'
,p_inline_css=>{lit(sin_binds(css))}
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>{nid()}
,p_flow_id=>11472
,p_page_id=>{pid}
,p_plug_name=>'{nombre}'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>#REG_TPL#
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_plug_source=>{lit(html)}
,p_plug_source_type=>'NATIVE_STATIC'
);
""")
        seguridad = f"\n,p_security_scheme=>wwv_flow_imp.id(#AUTH_{auth}#)" if auth else ""
        out.append(f"""wwv_flow_imp_shared.create_list_item(
 p_id=>{nid()}
,p_list_id=>wwv_flow_imp.id(#NAV_MENU#)
,p_list_item_display_sequence=>{seq}
,p_list_item_link_text=>'{nombre}'
,p_list_item_link_target=>'f?p=&APP_ID.:{pid}:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'{icono}'{seguridad}
,p_list_item_current_type=>'TARGET_PAGE'
);
""")

    out.append("wwv_flow_imp.component_end;\nend;\n")
    (RAIZ / "02_instalar_paginas.sql").write_text("".join(out))

    # Script para desinstalar / reinstalar
    paginas = ", ".join(str(p[0]) for p in PAGINAS)
    (RAIZ / "00_desinstalar.sql").write_text(f"""-- Borra las páginas 50-56 (las entradas de menú y los procesos WA_API/WA_DATOS se quitan en Shared Components)
begin
wwv_flow_imp.component_begin(
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>#WS#
,p_default_application_id=>11472
,p_default_id_offset=>0
,p_default_owner=>'WKSP_ENTREGA2FBD'
);
for p in (select column_value id from table(sys.odcinumberlist({paginas}))) loop
  wwv_flow_imp_page.remove_page(p_flow_id=>11472, p_page_id=>p.id);
end loop;
wwv_flow_imp.component_end;
end;
""")
    print("ok", len("".join(out)), "caracteres")


main()
