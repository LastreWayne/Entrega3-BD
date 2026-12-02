-- Borra las páginas 50-56 (las entradas de menú y los procesos WA_API/WA_DATOS se quitan en Shared Components)
begin
wwv_flow_imp.component_begin(
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>#WS#
,p_default_application_id=>11472
,p_default_id_offset=>0
,p_default_owner=>'WKSP_ENTREGA2FBD'
);
for p in (select column_value id from table(sys.odcinumberlist(50, 51, 52, 53, 54, 55, 56))) loop
  wwv_flow_imp_page.remove_page(p_flow_id=>11472, p_page_id=>p.id);
end loop;
wwv_flow_imp.component_end;
end;
