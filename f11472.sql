prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>7792993070849655773
,p_default_application_id=>11472
,p_default_id_offset=>0
,p_default_owner=>'WKSP_ENTREGA2FBD'
);
end;
/
 
prompt APPLICATION 11472 - Wheels Alpes
--
-- Application Export:
--   Application:     11472
--   Name:            Wheels Alpes
--   Date and Time:   04:05 Wednesday December 2, 2026
--   Exported By:     D.LASTREO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     20
--       Items:                   54
--       Processes:               14
--       Regions:                 36
--       Buttons:                 12
--     Shared Components:
--       Logic:
--         Items:                  2
--         Processes:              2
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:              1
--       Security:
--         Authentication:         2
--         Authorization:          3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   1
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_ENTREGA2FBD')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Wheels Alpes')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'WHEELS-ALPES')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'380BE39EC9BB98D4A7B6287379B5605E93181273856E82649F512C4B944CA509'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(7885146672077954562)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Wheels Alpes'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Wheels Alpes'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261027033130Z')
,p_created_by=>'D.LASTREO'
,p_last_updated_by=>'H.PENAGOSC@UNIANDES.EDU.CO'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461340035810
,p_version_scn=>'15849896058495'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(7884187080385941491)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(7884187811722941496)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884181772213941481)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884182026033941482)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884182326324941483)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884182626713941483)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884182971558941484)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884183230459941484)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884183519181941485)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884183874818941485)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884184163256941486)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884184469138941486)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884184713672941487)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884185064359941487)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884185391736941488)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7884185616444941488)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7884187811722941496)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7884201040359941549)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7884201664925941550)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7884201040359941549)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7884202106456941550)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7884201040359941549)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7884187080385941491)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:cHt1JBAsdhBQ33AnvpfXBU18H-3M3vYQlMNJXIW4-yc'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288817525025)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-search'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010010)
,p_list_item_display_sequence=>74
,p_list_item_link_text=>'Calificar pasajeros'
,p_static_id=>'calificar-pasajeros'
,p_list_item_link_target=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-thumbs-o-up'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288801748198)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Consultas'
,p_static_id=>'consultas'
,p_list_item_link_target=>'f?p=&APP_ID.:34:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-bar-chart'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010012)
,p_list_item_display_sequence=>76
,p_list_item_link_text=>unistr('Consultas de rese\00F1as')
,p_static_id=>unistr('consultas-de-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-search-plus'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288797345044)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Gestionar mis viajes'
,p_static_id=>'gestionar-mis-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:32:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-tasks'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7884198479456941543)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288223350038)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Mi cuenta'
,p_static_id=>'mi-cuenta'
,p_list_item_link_target=>'f?p=&APP_ID.:40:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288341728262)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Mis reservas'
,p_static_id=>'mis-reservas'
,p_list_item_link_target=>'f?p=&APP_ID.:41:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-ticket'
,p_security_scheme=>wwv_flow_imp.id(7883156033642353053)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010004)
,p_list_item_display_sequence=>85
,p_list_item_link_text=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-pencil-square-o'
,p_security_scheme=>wwv_flow_imp.id(7883156033642353053)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288021053397)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_list_item_link_target=>'f?p=&APP_ID.:30:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-car'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288173475504)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:31:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-plus-circle'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010014)
,p_list_item_display_sequence=>78
,p_list_item_link_text=>unistr('Reputaci\00F3n del conductor')
,p_static_id=>unistr('reputaci\00F3n-del-conductor')
,p_list_item_link_target=>'f?p=&APP_ID.:55:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-line-chart'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010016)
,p_list_item_display_sequence=>95
,p_list_item_link_text=>unistr('Reputaci\00F3n del pasajero')
,p_static_id=>unistr('reputaci\00F3n-del-pasajero')
,p_list_item_link_target=>'f?p=&APP_ID.:56:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-line-chart'
,p_security_scheme=>wwv_flow_imp.id(7883156033642353053)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010006)
,p_list_item_display_sequence=>22
,p_list_item_link_text=>unistr('Rese\00F1as de conductores')
,p_static_id=>unistr('rese\00F1as-de-conductores')
,p_list_item_link_target=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-star'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7319202612010008)
,p_list_item_display_sequence=>72
,p_list_item_link_text=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_list_item_link_target=>'f?p=&APP_ID.:52:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-comments'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288622154143)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Tablero conductor'
,p_static_id=>'tablero-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:33:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-dashboard'
,p_security_scheme=>wwv_flow_imp.id(7883151057560350749)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(6988609288004116137)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Tablero pasajero'
,p_static_id=>'tablero-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:42:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-dashboard'
,p_security_scheme=>wwv_flow_imp.id(7883156033642353053)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D09901CD579FEDFECCE5EDA7B57DA5D50001DA003190C489690B892E22AC708A32B4828807159070E2E3BB1CB5571A512A79254520E1862';
wwv_flow_imp.g_varchar2_table(2) := '830EBB08601D2069254015132E2321710881059230508880000921B4AB95F69ED999CEFF77F7AC7A66FA75BFD7FDBA67767746FDBA5FFFEFBFFFAF5FF774F78E22A0E8C314E929A8C96506E4ABA80C405A2EE3CEB16DF9B407E9B01F6FE4ABA80C4041A6';
wwv_flow_imp.g_varchar2_table(3) := '24DF75CBA73DC888C2F5A600A0206B39A8DBCFAC30A8242F3B0500996509B6C4E1CE0A6648A16C0A0032D32C52E26041663A32C436CA00146672BDDBF22E4975150119F1E55DF317B663389E0194A935CCE47AB7E55D32335EEFFB015693E794C7B0453C';
wwv_flow_imp.g_varchar2_table(4) := '75069088069ED3C39AEE27311EAB99837C8A78EA0C20110D39082CF7264768626C8E1B6700E5BE52050FF2290336C74D01400116C8E6800DD09A1AD5B23E1700A426EFB65A6C0E585BBE7C22CAFA1C308064F19CBB547AF2D49350EE620CC272C000B2C1';
wwv_flow_imp.g_varchar2_table(5) := 'B31E8573E6E7DEF554D5C2BB3735DFB16CDB84A5CBB75EBCF4EE27672F5EBEF5BAC5CBB7DC94DE5A33F633C79DF76FB5E8B3F6D36D38E858E63066D12DAC6F5066EB751433C54E39A05C504EF4D405B072AE06C7A02914308038C621052C8D2D5EB665F2';
wwv_flow_imp.g_varchar2_table(6) := '6D2BB7DCB16445EB434B566C7973C98AD65865C9C0E968B2E88B78247928C9B4B793C9C42B8C69CF31C69E4E6F90B19F39EEBC1FB1E8B3F6D36D38EB0886577B8E62A6D82907940BCA09E56609E6E8B615AD0F52CE2877009A594A5EAEDDE9A96AB8735A';
wwv_flow_imp.g_varchar2_table(7) := '384C215F0092F57CC13D9B462F5DD93A77C98AD67FC5F6FC92155B4FB2087B4FD3D823E8DA4A0076190044B185BE98F908DDAEA441CC0DBB0C7DBD9B7246B9A31C522E6F5BB1F55F68A65BF8DD4DF5CC49A9E3A093A0FD58C49E2C46C540C418752E8D95';
wwv_flow_imp.g_varchar2_table(8) := 'C48A676B1AFC1477FF1EDBB5D86AB015167F19A01C5EAB81F6339C0D7F5A12C51C3BCD4A724573F5CC17805CB523C3B2656BA278747C6FC9CAADEF03D39E44FF6723B9B0049381391A68DB97ACD8F6DE92E5ADDFA5DC0763E68CD6400174FB8A4D677745';
wwv_flow_imp.g_varchar2_table(9) := '1A5EC3A0D68206179C315BE805990106DA2460F0DBAE48E3AB0BF1B221485B8101E8B6E59BA6C6A1680F18D73550F88497019CE553C6A647E345AF2DFEFE960B5304D5DB4000B478D9D62B3456F42A5EAF9DADCE61D4840A713D4C174BD9D546388125D8';
wwv_flow_imp.g_varchar2_table(10) := '2B8B576EBD5AAD5A439B5A00618169E66111ED59544F1777B851B8049663853E7A5685C9F32CEB2A58C334EDF741CC444A01B4EC7BDB2B3456BC19C3A9C0E6B8284D978B329761473F87D4A073A0156C803DB16CD976D7DAC8C4AC14409D91F84378636B';
wwv_flow_imp.g_varchar2_table(11) := 'AA88034A271317652EC322EE2AE571AEB3A8299BA8AC243B230C2E346A246AC39D4F198096AC68BD13AFFEEF7032691793137F7863D6CC076F558D35976C728C508DA856AAA25402A0853FDA548E0EDD87CD71E1C4C49191E3E6281124BB14C3D422C665';
wwv_flow_imp.g_varchar2_table(12) := '320B6E82D02960FA5E55A7320B80E443494994F414D3CC5327E0B8044B4ABB8448C0AC41403A089D0269A8EF66F1DB05F85C592C00920FC590D0183ECEFBA1ABA5DC31E4A7E55C1F1F4CFB013E19F0ED850540DEF2BC78F9B61BF0C279923769BF520684';
wwv_flow_imp.g_varchar2_table(13) := 'A5B5C8A6CD91DFA30F1EC5A463E508A0F9298B9751ED380C426406BE01C49896C3D9C7B1B2C0FD68DC11FB01477E8F3ED85B0A95EABF769A3F00DD79E77F9761C4D7612B2CAA32102E1EAF33BF0079F6DED70C345056390B2D7BD7116EB2D0557F8BACBB';
wwv_flow_imp.g_varchar2_table(14) := 'B2FCBA778EB39DCEA1721529ED6533FD28F45E7CB49A004600C29EC725DC647974F28C98ACBBB2FC672C85D7F35B435F00C223CC1F80C2CB53C1122703B6354422873D8BEC0340F8E51DD815591A871161648462731691983A3D0368E1DD9B9B30C10DD8';
wwv_flow_imp.g_varchar2_table(15) := '321609EB199283BB1247C0A04CA1E335034DB77F7FAB4D1DC5D47100E45EC16216E118759775754D1883C28CAE26553128885E952BC27AE2906C1666CE60E400C8BD30118D297D2D20C32FC1DDFC2B977BE604430B91CD4F2D390072F73EA9257204207E';
wwv_flow_imp.g_varchar2_table(16) := '89720F27BE6FEE1905C895FF22B5E4F9E61940902CA627F010FE87170A3E5009DF990C8B7CDF32186D77FDC1CF56A51031928C16BB31F27CF30C204C956506E2A97773CB18475D46276DED4F679AAAC28E630692A0451D191C063D0308E75BCB0C640F81';
wwv_flow_imp.g_varchar2_table(17) := '4CBB3C2E7BA8F0B833B5CAED07A335C30789DD7CF0077DB04C0612CE23AB77007940AD3D50D08B1017191F7ABBDB815A90EEC9F813981F0C2C93819C15CF00D2983620674A963BB7A9EDEA3C0EBD3D27F5467D59EF470ABF6700D92608E7425BBA27A23F';
wwv_flow_imp.g_varchar2_table(18) := '653C691EDDEA62D7E96310EBEB84E6A646BD51BFEBF4971616CDD2CF4157248890DC520BA01CE7D59A339E2B3C7A4AB6F3D41710EBEF86FAFA3A9835639ADE1A1AEA90D6059DA78E996C39AEA05B10A697616CFC0328C7B95499A46E3C6DC5633D505D5D';
wwv_flow_imp.g_varchar2_table(19) := '05575C7E11141545F43667D6455053530DF15837108F179BC3284D69E1FB07500E8E86208AD1D7DB01FD78DAAAAAAA84ABE77C1DA2C5458389A2FE55B32F8651A32A749EBEDE538363A29D1CA449D4355F7CFE01E4CB3C47D80521AA8B41A7AC9EAE36A8';
wwv_flow_imp.g_varchar2_table(20) := 'A82883AB103C2525D12CC78876CD95974239F2F4749DC0D9A8378BC73F61E869C84F00F94688A9C00588542E2D99D04F4B0C79E7CCBA04CA4A4B886CDB686CF6CC8B81451874757E09246BCB388288F90920DF054034900E1347D4E535FA8AAE69499832';
wwv_flow_imp.g_varchar2_table(21) := '6902545765DF0EC954515B3D0A269D3F5E074F77D7573CB501D133BD516DC6CC9B845A0100C92B95B09F53D6FEBED3782AEAD12F9A275F708EAD2F76D14F9D740ED4E0B5129DFA62FD5DB672C110EDBC5169491EA002009257AA32A4A074D1E9A707AF7B';
wwv_flow_imp.g_varchar2_table(22) := '18633073FA34604CBC388C319831FD429401E8C6EB219AC182F233E77A5DD2220020C521B838A4D81A575D0FDE65A6C24F9D6C7FEAE20A9A0335782AA3D31E0191EE589BE4E1B771993F0206908D751B52D8594F0CC4A01FBF8A9796964243432D9C683F';
wwv_flow_imp.g_varchar2_table(23) := 'E5A93534D6027D3BEBEBE9806472C07718BC638B47F76D5081021F0012094B84474114922A7AF0212989F4F7F7C3CBBBDF849DBBDE126F2F9FE1DDB5FB2D88C5E2A40A523AF51D8F2BDEB1C5A35BCCE4ACCB019048E1D3C31291B08F325D8F3D8F3A6A22';
wwv_flow_imp.g_varchar2_table(24) := '11C70BE76E18775E0B2CFDAB6BE4DBADD932E79DDB02F4BC4CC52C241E69B879E3F9C50190BC73F2122997BC432FA541669BBA8B7CF337A7C3FC9B2E51D2E67E937E601FF0B4785AC615E4F59E358070F3069C0F07401C6E3B727EC461E759164DD3347D';
wwv_flow_imp.g_varchar2_table(25) := 'A628C6C71433A79F9735EE9570F9F471403AFBF151889C8E7C489E47109BAEFB079047FB728956C31DEBEF040D6F1ACE9E3915CA4A5C5F0316365A565A0C33674CD62FA463F8245F58302F184D24C8FA62D6DD3F80640DE7903FD6DFA35BBF72F6647DCB';
wwv_flow_imp.g_varchar2_table(26) := '5BF5F4C561F3D3FBE03F7FFD9CDEB6609F683C7EA25F75B9A1939ED8D3FE48692306401A9EBEE2F11EA81C550ED32F1ECBADEFA7473AE09E9F3C061B36ED80575E7F576FEBB14FB4CF8E9EE2CA7DE3D273F487B1B19801522EA3E080FDBC601EF6823AC2';
wwv_flow_imp.g_varchar2_table(27) := '601B1100A262D07B3E78FEC2A7EDD3B8794D249370DF83CFC0E9CE6EB8F92F67C3DFDEF36DBD519F68BFC431E2E129B872F634A01B8B0303FD3C1661BA3D5428126115428C7E99F2024041A7858A3110375EBFB87236FFD7F8FEF4C17138FCE931983DEB';
wwv_flow_imp.g_varchar2_table(28) := '429838A10918637AA33ED13E3EFC057C7088FF00F5CACB8DFF4F662066D8F25B9CA120EF0C20167008A67E2A70C096209188E926264F1CAD6FED569F7EDEA693473754EB5BEBAAB1DEA07DFA79BB959CD63F7F7CA3BE3F60DAD27786F9CA194041573668';
wwv_flow_imp.g_varchar2_table(29) := 'FD96E20DE0E38B9A9A51164A76B7A6DA789DA3AFDFB8BB6CE5E8376976AF7CA4F84AA24530AAA20C12682B451B2E5BF358CF0AC7194059EC4393904C26F46B93FA3A6316E14571C18431FAD0BBEF7D9AFE77D208F477DF3B0C783E8349130D1EB07C7078';
wwv_flow_imp.g_varchar2_table(30) := '70AF0E6D18B39D953A383C643BBC680201100FADEED9E3B9E92EE9C491A4079DA8BAAEB6D2890DC63456C2AD0BAE824FF05AE7E1DFBD00CFBF7410DB01A0FE27786DB474D135D05097FD479CD6781B1BAA107C1ADE134A38DA1A2E838100086BE5313FD6';
wwv_flow_imp.g_varchar2_table(31) := '5278546123A6E1B72B40D5F575CE0022D185375F0ADF597A2D7476F5C0FE031F623B049DDDBD70D75F5F07B77CEB6262716CB526489338EB39320E93C148DEC78185F7EBA3A619B341AAB84EFA22F8CD6BEE8D5F83CD8FFC00EEFFF73BE157BFB80BD6AF';
wwv_flow_imp.g_varchar2_table(32) := 'BD1B6EBA611AD098932C8DD599D7591A819608C3B59971E53F80BC4F676688744649EAFDFA5AE78B689DC9B23A776C1D8C6DA901BA38B6901DBBF575868D14681D99950D2A4892475FF21F407A606A12A4E173305D5D802BC68C2953C33BDF019A39A35A';
wwv_flow_imp.g_varchar2_table(33) := '37A7AF0669D63D6B7F904161678800C85F1A1833C26CEF50F398C129FFED1DDDFA3063FE7CD69588AC6C8E2D2BC9DA175127CB636456562A1FF825EA9302D0C90E3F7F4121568AF693860DC68A04B224A65340910F167F3E280350563DB3083E62B413CD';
wwv_flow_imp.g_varchar2_table(34) := '8A3B8B3028C52246313B10407CAE41764E472C20B2410A5844596A495D804D2C2EDD011B56234A9B015D40629555982C8284324FACFC20E8A57752D9D6DE057C2EE2F0DF4EB475EA4A526F3EEA3B762BDD117D65379A4613E34A130966C7A6A606806C06';
wwv_flow_imp.g_varchar2_table(35) := '82F1207CADF4BB3E31F38FFFDA4ECABD727AF0FD63404DC6EBB636E3950F7A479AFEEA952B2B91730956AEB9A0060C00C9681F42BC5DF44351089EB16737C3592D63A0ABB307DA4E8A5F483FB0FA19F8D5DA678423FEAABD1B7AFBFAD15613904D1D4469';
wwv_flow_imp.g_varchar2_table(36) := '3F4C25ACCA99D19C92CC8D336FC0A30103C8E5D8092C031A9C3E750C62FDDDD082C0F9C66553A0A579B49ECA037F3AAA6F4556743330997089C1A2E89D8347F4BDB35A1A40B7D932067DE8020232DE8DD2C794AC4C97CC8DBDCAC0729B6E2E6000B944E1';
wwv_flow_imp.g_varchar2_table(37) := '98817447AD7B2E5AB1605FC240AC1B9A113497CFA03F4166D0DC54A7AB78FBC0617D2BB672B394AEE5ED039FE88496A606608C01D96E6E6E441075EB3EE98361AD3CE656D6BD800124EB8E18BF536EE88299669E318D0D30CB040F692D2B2BD17F65ECAD';
wwv_flow_imp.g_varchar2_table(38) := '7D1F8286FF88A6B225F1C6E15BFB0E415D1DDEB9367F5F883106B3A64F8306FD27F2BA817C5369331F740D4900F11247EFE1F4F4B443457939CC9A390D8A2296F01075341B74E183D18F0F9FE4A9F04C3FF4711BF4E1F54F7393F152594A51515104E6CC';
wwv_flow_imp.g_varchar2_table(39) := 'FA1A94959702F9964864BF6B94E21D8A5B4B86F3D97DACBEAB7B9A719AC09960C6F4A9693F519712A5530BF5DF39F8196D94B6FDA64E0269A6E2687131CCB8642A5E06193EB20066C04C9BAAF759A64293304400647A9B1984653F1EEF83442206F575B5';
wwv_flow_imp.g_varchar2_table(40) := 'D0585F638C6488D5E383CE68340A2FEEDC0F74CA3198FCAFE945FBE777BC0DA4BBDE7C1A9FA975CCE83AFD149A18E88778BC3F73D8615FE4E07110573494E5854910005046153C3B6423A8507512C143161A1B6B69633433486307804104268C1B0B478E';
wwv_flow_imp.g_varchar2_table(41) := '9E80D7F61A17BCA0E0B37BCFC770FC78074C9C708EA3B6D18D75FA7842EA34A63049BA75B52B0100655441A57D85AA1309E39D9F46BC60CD74D16AE6FC897F06C5784AD9B865B792598866B20D9B77E9B3CFF913787F6F668060B409EEA41480D2A33134';
wwv_flow_imp.g_varchar2_table(42) := '59685904CB58E05D8687240C8F0FFD3D1645525E5E429BB466CD7149B418265F304E9F85F6BD483AB2000009B649444154BC95FA4A6F85589AA8EBCEAB6F7C82B3CF499832693C448B8D676ED942867EFA15581A4BFA78ADC4D0445ACC964530E9A16C34';
wwv_flow_imp.g_varchar2_table(43) := '110059D32FE695BC84985E3C0709323AB34D1C7F36949694C0A66DAFE3E52C55C09BC749BC60DFD8BA1BCACACA60FCB81667A3D65194B3EE0EE57E20A7302A49204951A498BE5A4F99325E7F797EEF1FBD7F23A319EC285E4F5D38797CFA2D834082CF4F';
wwv_flow_imp.g_varchar2_table(44) := 'A50200CA4FC7FD7A35FEDC16282F2B85DF3CFA2274F5187F7428A393647EF3C80B5051510EE79ED324231A2AAFB7B955DCC59103A08C4CD257EF72BCE178A2AD03EEFDF5B3E6A94C2C7174EAFAC57FFD2F9CECE8D44148BAC4244D2EBC436DF602DF289A';
wwv_flow_imp.g_varchar2_table(45) := 'B4B97E0E0500719D971AB064B22F36003B76ED83F6931DC05804DEDE7F08B66E7F4758DD96A7F6C1FE831F0143D9B6F653BA2ED269ABC00A5C6BDF9679E811470E80CCDAD0DF7BBDB4732F9C3A751A4ACBAAA0B6FE1C881415C3FA4D2FC17B1F1E37B9F8';
wwv_flow_imp.g_varchar2_table(46) := '1B7A3FE8F1D69D508432245B5A56A9EB229DDD3D7DD9822670F58DBE4216CF17D12905A8234F1671000576F4849714FA39DF9776BE89CFA47AA17C543D8CAA1A032C520495D5CD4035FDB7FBB6C109CBFB42F49715444FD5EAF8892EF88F5F3EA9F38E42';
wwv_flow_imp.g_varchar2_table(47) := '1992251DA4ABA7A7175EDCB117DA3BBA52EC69DBB4F4B1B4BD343EE71DAF72CE5AFD8C8A0348B8CEC28CA6DF0126C5A2FAE8B1367879F71F213E3080806982F20AE3AE3039515C5C0A04027AE1ECEF7EB60E7EB7F90D68DDBE0F7A7BFB116C7D7A9F683F';
wwv_flow_imp.g_varchar2_table(48) := 'FE870D400F632B107C2443B2D448576575133EA288C3CE5D7B816C117D243471000967C3523561190F8C22664C2C7FF87F47E0B53D748DC3A0BAF66C2829ADCC324820A076FA74376C7DEA1558F7C40EFDED427AC390FA44EBECEC06E229B3802FA58874';
wwv_flow_imp.g_varchar2_table(49) := '926E4D63BAAD8F3E7678714D331D4B090FE16D00000A291B823578072F76F71FF840BFCEA9AE1B0BC5D132AE83340BD5358ED34156557B16D0298A1AF54996C68807381FD24D7C9148315E98BFAF5F68DBB23211F4DB4AE61D71E802C82595B1581C5EDD';
wwv_flow_imp.g_varchar2_table(50) := '73100E7D7418E87453533B168A8AA22E52008C458080108D960333FF519F74301C03970FD9A826A0E269F143B4FDDA1B07F1D436E022253A2C78D488AA53C037EC00F4E24B7BA0F5A93FC0F66776C117C78E43297ED3AAC2D316C38B6508FC63143882B6';
wwv_flow_imp.g_varchar2_table(51) := 'AAD06609DA3EFAC57178FAF72FEB3E916FE0EBC37C490721EC0C20A5FE1AC90D2208D2A9CF1A25E510D5DB28282DAF812A3C0DD1B724C6BC05122D1D05D440F873C60E630C2AF15B5E55CD59BA2FD1920A307C431F1D4EA35C5367540FB2D89006C7C2EA';
wwv_flow_imp.g_varchar2_table(52) := '3803C8A1E62C1911FAFB9833419EE905119C3ED360B1A8605535CD30AAB211E8D4E3C716E9A0E6470781867454D5B480E1DB59B617F1AE366C6A6143725563CBA041AF2D5D80E80C200705E8BC108090CF414B7043EAE19AAB4882CB514A33462654CB14';
wwv_flow_imp.g_varchar2_table(53) := 'BF756B00C84BB623039E516B754065DF1A0626C59F6AAB325D531641A7E6ED4AC65D1FB53400E421DB115664A056C6D180B3ED210CBE474A95F1CD043622E1FF602D53CE48D4D400504A50609BD29D649A0120094705D41758729081C15AA66C4BD4541A';
wwv_flow_imp.g_varchar2_table(54) := '4029DD2CE9FDC22BE567DA3685CC34628E76469859E15ADAD4481A40A9DCC659D298815284C16D0A628304B18E55CCC6513125052E2F19E0D732439B59236B793C03A86EE0641BAAB7797FC1AA1E39BC2CA6A35E44B36578CA78F46C0DC39CD267D65238';
wwv_flow_imp.g_varchar2_table(55) := '4C6BE63C0368EDDAE571B4B8075B9E2F3C409B7473A326086B6AD568B4D522ECB3903F7BCC5ADA9A72237A0690A97887B9CDD1C62641C2C9355DB651618E78D8C81AF7608244847D16F2C7570D7D012802495FC62917FE9A4D828493EBCF7278D2D680AC';
wwv_flow_imp.g_varchar2_table(56) := '7D351EA4D7D0269F2E667C01A8B8AFEB75D46F731D84D4C2A22803D6A25AFB7CF5625CBA7C9F59437D07401EA0BE00F4C823DFE903064F99D60B1B1049817C9144B45A79842D60EDF41A5A85A5FA0C7C0108F08368BF1F3785453803983161DE6019D113';
wwv_flow_imp.g_varchar2_table(57) := '87DAE1A88079DF005ABF6AFEEB8C4188DFC6848F2F81F0472E0BD58C6AC7CF80489E359B19480C786976358D3920398D357D87A5EF8AED791212532DC29563F3222E8AF078AE5986F2EC19480478194A8E36D56D41D2E7D8E4160FB6320D845E4F053E67';
wwv_flow_imp.g_varchar2_table(58) := 'C610F63E8670C4AC996FD3D900F2A072C7CFFF7C0034F6371E447D8B60327CEB18710A346DA55E3305812B0110F9B161CD3CFC36C61EA07EA179CB4038B3297B60E39A05DBBD79982DA50C40A4BA32F9D54F70BB179BB914E60733116E1B7D3CE86C69C0';
wwv_flow_imp.g_varchar2_table(59) := '769835D2EDA9582905103D534942641168D001FA279C634A3715E46A4885A1F132F1250C14DD4A35025017501A8054A87D7CF52D9F2499F61700A0EE572CC1FAE126C8CAA4B62F6B5245223D47606BFC704463376CFCEDCD5F1A6A650332A4ECD66900F2';
wwv_flow_imp.g_varchar2_table(60) := 'A3D6EAF6E3AB17EC2B2E62D3D1E00BD806172BCF2051BA636A3137D2E26108A84AA4475F3352F307ACC565EBD6CCA3BFEDF6A8912F9606203E9BFB4866CE1E7B705E5BBC2D7123306D754A3A932745F7B455AACC9307C108298C0B55DD8B35B89E6A118C';
wwv_flow_imp.g_varchar2_table(61) := 'B360732351A1A5CD9B172536AC5AB092696C25AA8D61E32F8C3F541891CB0002A7976970EBC6D5F37F4C35909396E356360339995DBF66DEEA62488CD734ED1F91EF336CD90B469D4D2C5000BF914864816EE6FE531412E7AF5F33FF090939CFACA10088';
wwv_flow_imp.g_varchar2_table(62) := 'BC7B6CF5A2231BD72CF8679C52C7E164330F69CF622BC00693E0BC60B61C187028815FAAB627197C2B7E2271DE86D5F37FFE28E61AE9A12CA10128150D4DA9EB57CFDF8681DE184F26EA4083AB41D37EA8017B148FB603C8A7EAA72C50D5B05B3037DA01';
wwv_flow_imp.g_varchar2_table(63) := '04CC638CC18F34C6AE298B15D76D58357FEEE3ABE6FFCFE62D8B12E146CC82BD0682B44FF691B479EDA2531BD6CC7F79C39A050F6C5C3DEFCE0DAB175C84C08A76C58AABE391444B341999885F3FBF1E8914CDD134763D9E02E706DA925AB0FA3551FDEC';
wwv_flow_imp.g_varchar2_table(64) := '7A8A9962A71C502E2827941B3D47ABE6DFB17ED5FCFB37AE9AB7F3E1876FEE849C7DEC9EC607E68C26ACF9694CCAE687161D7B74ED2D1FADC3AF9FEB1EFAF6AB1BD7CC7B7E23DE820FB4AD5DB03D50FDC2FECF7B9E625E87B1530E28179413E10486C818';
wwv_flow_imp.g_varchar2_table(65) := 'FA292CC4D8F8A6187FC8764496DF56C9F0244A0268E864D2D153F1C9D0A8BA2CBF213522D692001A3A991C3A9EA670E608F91493F856B13A9E614900F1D414E8FE33A018F26EEAFC3BAC6B081140211D127A5885555819081140211D121E33E707DE7E64';
wwv_flow_imp.g_varchar2_table(66) := '3DBA9B3762810068A42534BF0F0D3558E3D5D402201E8BBC03BC84AAB320EF939B04CF67373975E3F99C1D7C46C009D402A0E05318BC054E9443823C34B36301503E6439BF8FC27CC850BEF99067001A2A47A10BD05D86F30D0472FEA473E71980D29DCB';
wwv_flow_imp.g_varchar2_table(67) := 'DF3D17A0BB0CE76F5CF29E050220EB0168EDEBEE6511746A61354433F0FF000000FFFF4A8F62760000000649444154030023F200ABF3A1B6600000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7884189243875941499)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D778C5CC779FF76AF97BD4A89E52A79EC3A8A6291E422C792EDB800112C233112C446A018019C021B081CE78F240802248683382EB06338';
wwv_flow_imp.g_varchar2_table(2) := 'B10D17413664B8CAB2A5C82245AA59A248492C1229D1244551248FA42891BCBA77B777EBF9E6ED9B377BFBCACCDB797587DC796FDECC375F9BEF376FDEBC72D93FFFEB9F16BDD2C70468BC78E87A6F3F6B1F85EFA32C08FC2B0AD0D432498619AF3DC55C';
wwv_flow_imp.g_varchar2_table(3) := '91908C100012624BE06A5A815E2ECA0A7B278A727A7D24EA01CBB3A22D64E93400243C167C77B8285393D80ADE680D00979893AF0A102201B296B7333D2D6A18004174A2C88895924816313508172BE6A901A0D8A115EC2A02A5A2A0A249220A12866327';
wwv_flow_imp.g_varchar2_table(4) := 'AFA71B004E56871961090B14FFAE89B7A14EDAA51B004E56FBEF65DDD2D10371186D1C9573AC100740ECEDD3D1EED8CBBAC2D103E200887D7CC51EA18E9D107A85A3C0D877B2A3E67E2BC401E057826E97200F043F88042F41CEDDF10740DC3C26E75F4D';
wwv_flow_imp.g_varchar2_table(5) := 'BDC403419C63AA0911490004A1FE120F2D3D8C40E45215927B5C1BCE13B6D206299200B0E1106074842B2D40432263AD3D58E67A1BA44802A08C5DE00736FA062E530B48B707965A176B002C55561F4B78207583BFF370588DA91A001231952852E77889';
wwv_flow_imp.g_varchar2_table(6) := 'A519DE41EC4C518DA99200A8469487DF9DEDF368685607A89B2902F754CF9064A1BC1A495179541200B4F783E992AA3D10A06EBCC5544F05B214B0E0D5D2797F1E9004803F21BA958D0728906CCA6BB9288241A18600E027B27494DA792DB03855EA6E31';
wwv_flow_imp.g_varchar2_table(7) := '661A00763DCCCA02EB6A26218919B1D08ADA32B1BED30088BA9FC2902F160B6168123B191A000ABA24F6F1A578C88EBDBD127D2A0E8034592DE1201152C5F1E522323C492E4A403CB470D350BC4E1C00B256FB028CAC107143C3A10C5A7F5F4E05E08D77';
wwv_flow_imp.g_varchar2_table(8) := '62E154CEB74D615E1C00B2C6FB8A05D95EF02544D612097A59FD2558AB2275729953B92AB9A1F311332838008462700202CEC60FC9D4DAC6905817897939E100A8AE07C45CE422C32703B1B1C945AEAE72F4806C97840F00590D1D4DADBEA2EA40AC9A41';
wwv_flow_imp.g_varchar2_table(9) := 'F536680EE51E70ED129BD80B1F00AE1A961BA38FB407AAF540597B9BD80B1F00651AE903ED81703C6033F853C11A00D40D7A93760FD80CFED4E41001E0A402D543F9C609F1CA05698689F6408800501792229CC2855BA263207DCA8B0448C9EA10015092';
wwv_flow_imp.g_varchar2_table(10) := 'A860A7835B8113D3CC422240120900B1BED3547E3C203178FA611FBB361A003EBB24AD81223178FAF49C9A66AAFCAF01E0B33F9212283ECD8B7D3355FECFAA4252EC3D160705259C2D411A07CB12AB4356159212EB8130159770B604699816F890156F4B';
wwv_flow_imp.g_varchar2_table(11) := 'F414C8479786DD44FA6C109482BE14F1D528280B2AF8D63000E23D32F13D151B4D25148977D85BDE0D0E00B1F740EC15B47A29813909AC446A5D7000488A072275BF162EEE8160022A3800885BA629B507043C10CC195B0340C0F5819304D3B781AB2D2F';
wwv_flow_imp.g_varchar2_table(12) := '2098519CD74336AF0150E1B1703A6971B10013D7CED3B4B850A8D0229D05F1437A6400889F2BCC900B5EB3C5857918BF720EE6E76668C23C96991AE87D781E880C00E18CB3E1395254D20209FE6B57CF019E01CC3698C732AC33CBF43E1C0F440680C0CC';
wwv_flow_imp.g_varchar2_table(13) := '0B7E00F7AD7AA1304B46FEB3505C5CA03CDADA5B01131E60D9F895B3803478AC53381E481F00627A6A29CCE761E2EA7928161769CFB6B5B5C0EDB76DA709F358887548A34180DE0827A50800E138CC8F94F9F9191827D31E0C706CDFD6D60AB7BF6B0734';
wwv_flow_imp.g_varchar2_table(14) := '3735D284792CC33AA49920402910C0E0B14EC17A201B2CFBE4700F6AE68417B793D72E3047E472ED70C71F18C16F162210B0AC0C04D7C600DB9A347A1F8C072A0110542494E91FBF794A101AE1683E4E963A8B45837B4B4B33BCFBB66DD0D4D850E60D3C';
wwv_flow_imp.g_varchar2_table(15) := 'C0B2DBDFB51D9A9B9BF1904E952608708AA529132DD41BE51EA80480D157CA0595330C0565E522433F2AC2E4F805328AE31A7F111AEAEB49F06FB70D7E53353C13BCEB1D37515A2C5B5898A33C302F936AC1BB32FE70A3AD04801BB5AE13F6C0D4C41B74';
wwv_flow_imp.g_varchar2_table(16) := '8D1F1B64B259B8ED1DDBA0ADD518DDB1CC2975E45AE19D8416DB200DDE2B989EBC8C59E114CA1826AC4DBC09350002E89FFCCC3598CD4F30CE6FBB790BF474E7D8B157A697D0621B93CEE0376E1E56EEFD96447CAA88583CF59A7E2592BA41DD069730F9';
wwv_flow_imp.g_varchar2_table(17) := '11FBC6D10DB06A45AFB4006C73C30DEB58BB2972165828CCB1632599884F15AAC45703A49A7825B21A07C9045A915CEC4E8E5F644D56AEBC1ED68DF4B163D9CCC6B503B06AE572A319E3AD2A6C0CB6C16CC3D5B11A69F19C02298ED86A1C24132033536F';
wwv_flow_imp.g_varchar2_table(18) := '928BDE79DAA4A5B9096EDEBE89E6ABD9ECDCBE0170F50879E045F1F4D415CCC63C957760F95158AA8BF57A3C0120A6BBAB27C376FA3CB9D985737553A9B7DD722359CDA9330F7DEF71F5E8969D37B0F6F9E92B897B5C42417732FBC5336211104F00885B';
wwv_flow_imp.g_varchar2_table(19) := 'E94819A6D38B64AD7E6AFC12D365F3C611A98B5ED6D021B3ACA71336AE5FCD6A27C934AB48A644AC20D44C989EF536AC5A8AD402A05AC7C8B4C78B5E7CA213DBE4C89DDE8DEB0731AB346DDE380CE69D62BC433C4DA65B4A050833131B5985D9454CA801';
wwv_flow_imp.g_varchar2_table(20) := '506507140AB3654B9E3BB76D824C467D90643219D8B97D33D376962CB52EA85E1562DC6B27A30150655F4F4FBEC938AC1EEA533AF5618C4B99653D1D304864940E617AEA2D33ABF73E3D902200843F379D9B9D8202B9F845DFE3C5EAE8E635980D346DD9';
wwv_flow_imp.g_varchar2_table(21) := '3C422EAEEBA98CF939949FA7F95AD864023032450008C23D6E1E2FC20C37026F195D0F8D360FB9B97128AF13D3BFB9B11EF81B64D3E40659399FF41E0531C42518000E1D2D16470E8DC58B67672600D7E5CD16CF1F3C0A3FBDFFD12AD26EE1B6070F1D33';
wwv_flow_imp.g_varchar2_table(22) := 'C5D225D1B9D949761CBF4C1061ABCECAF401C0C9DF0A81814B90D3D3EAE7DF7E559C8E6C45482410FD5A25C2BB7A9AF401C0C9274EC070A277299FCB4F00BEC3EB42E2ABCAAF8A8B0B0588F759C07247DCE0905C0044E8C99999ABAC47FFE1D377C1CFEF';
wwv_flow_imp.g_varchar2_table(23) := 'FDFB48D2673EF561A6477E2680A74519777519BF2057A74139A7E40220224FE2F3F978230ADD98CBB5C1DB760E613692F4F69B87A1A3A38DCAC6D5A802B927410F22DF44D4393EEC4E2E007C18ABA2499EDC8032F9FCD10776425D967761481D5F52A02E';
wwv_flow_imp.g_varchar2_table(24) := '9B850FBE6F47E9086096D38D15469289F0F42C692FDF7B924D6B88BCD49F38F2E3DA3B5A9EC964E003EFB5EECC6219408910C2FBF7FE3BAC3BCFB3643528886B93F0AC1190A4D8C51A00023E87D2C09ECF5BF3ECDBDE3E0A9D39EF571C45D85743D3DBDD';
wwv_flow_imp.g_varchar2_table(25) := '0A6FBF7593C1A2582C7B2CC3284CC1960FFA525FA8B24A0340C29373796BBDFD437F78A344CB60493FF4BEAD4C4050AB417C0C326166C6B5D224AA62AF38E8794D220280AC45B2F4BC896AF27881693EF1D9D3D3019BD65DEF8BF15B5767E0FBF73D03FF';
wwv_flow_imp.g_varchar2_table(26) := 'FEDF0FC0DD7FF74D9A307FCF8FF601D6F9613ABA71057476962E86C9857010D320D71E70ADB4B12868C0D888742AAA044028CA7908A9A8AE2870B2C7B6BCBAD606CBF9B9692343B6B7EE584FB6723F8C910387CEC2A7FFF17BF08B5F3D0DCF1F3C01D7AE';
wwv_flow_imp.g_varchar2_table(27) := '4DD184F99F3FF05B5A8734A29C91A7497BF3764BA7B9B929B3389E7B5E71490D55931B2FC5F3111207E514EBA082DD3C07806D5B87A5FBE1C1475E82CF7DE1C730359D776C8B7548F3D0EEA38E347C05DF6DDB399D785D797A9DAFF480F152BC8A08A9E4';
wwv_flow_imp.g_varchar2_table(28) := '9D9A129C52144ADFEACCD66561EB0DABA46C3B73EE2A7CF707BB599B91D57DF0677F723B7CE65377D184F991D516CFEFDCBB1BCE5FB42EB8594397CCD6D13E200B5394627E6E86ECDD3AD5AD8E34ADA15FE514A8868C1735758E1BFDB78EAE81C606F177';
wwv_flow_imp.g_varchar2_table(29) := '7D171617E18BFFF3202C1416A8B89B6E5C0B77DD790BF4ADEA061AB1246A317FD79DB7C2D62D6B01FF15E60BF0E5AF3F04D8168F45526B7303DCB06935252D1617617ECEF94C03C09F3BA0A6FF69000874BF39FA23E98E9BD6E0AE32D141956ECAEA8E9F';
wwv_flow_imp.g_varchar2_table(30) := 'BC0C675E373E95825F867BEFBB47CBEAF916EFBB7D149006094E9C3A0FA75E937BE06EE7B6116C4A13DE19A699186C7CC1CD572379633500047CB6B0607D906AC3DA15F62D6887D14D59FDA5CBD617E2D6E23782C888CF1394B5207594A64470E90DAB6D';
wwv_flow_imp.g_varchar2_table(31) := 'A9C875B7619DA51BAFB36BA3102A79900B8BF3D548983B2354048030B4653AFBCB94451AB210D7199740B105A6FEBE4EDC09A7F16B381F37C8DBDB8DA54AE3C87E9BCBB5B08AABD7AC952756E892E95F65E886A616F4FBC22E9EB2AA1401005D6E318D65';
wwv_flow_imp.g_varchar2_table(32) := 'AE22DEC574C6C71F80DC61459B96F57601BE918579D1B46A6517239D9CF45E9E9C98B000B36A85D59631C14C852D5808D0DEDA085D5DEDF4C635D59BE68C3ABDB5F7802200D833172B75E84DB1C68153F123E9E0C075D2F286077B581B9CD79B6062857C';
wwv_flow_imp.g_varchar2_table(33) := '8600ED7727CFB19221AE2D2BC48C0B7687079723054DBCEEB420A88D8B3E4A4406C83F060008D03A05DEE7E7D24303CBA439E2B33A37EFD848DB4D4DCDC0AEBD2FD2BCDD66D7DE23305DBA4F809F44ECE9B4A64376F4766503FD968E0B614D83821EC302';
wwv_flow_imp.g_varchar2_table(34) := 'E41F0300D875637CCA16168C6F7DA246FD7DBDB8934E9FBCFBDDD0D4D448DB1D3A72027EF1C03E3877FE0AD0B30119F5CF9DBF4AEE0EEF8343474E521AA4FD9B4FDC41F3B29B8155968E0BDCC53B1126CB2A81F4F248D100F0E866BC096692F4F6785FC4';
wwv_flow_imp.g_varchar2_table(35) := '9AB4FC1ECF02777FEC3DACE8E4ABE7E1BE9FEC852F7EED1734DDF7933D70922C7B9A049FF8F87BA1A78B1BFDCD0A817D4FB7A523AF3BD4C4DABFFC6C420300DCFFE14D2593A2A5D918C5CD6399FD07DFB309FEF9B31F65EBFC766D5B5B9BE15F08CDFBEF';
wwv_flow_imp.g_varchar2_table(36) := '30A64C76345E65ADE442D8A4E17537CB54ECE5C34C85D46078680078F8B548A62826490BB9DB6AE6FDEC776EED87AFFED7DDF0913BDF01DBB6AE855C7B2B7477E700F37FFCE177C2D748DD0E42E387B7D986D77191DC8536CB55EE5D271A4AD1E12A4989';
wwv_flow_imp.g_varchar2_table(37) := '4959255C52CCA458341E6140135B5A2AFFBA2396CB249CDAFCC59FDE0AFFFAD93BE19EFFFD247CE76B7F45F31FFFE82DBEA73DBC7C5EC7627191AF0A27AF346695A2C9D67E0D005BB75885456E146D69363E4968D5C62FD7C29DA58A8B1678E3A769351A';
wwv_flow_imp.g_varchar2_table(38) := 'A94359B200503120A873845377F0A3281F5C4EF45197373795404A5CC3EB1EB55E7EE5DBB7AB08047B3281D2640180746AB94DAA1C51C1D81293B1642C2EBAD0592D22CD317589DA457D27D8B32F9205004F73FC12906871689AE1960F67F2D63D0107F2';
wwv_flow_imp.g_varchar2_table(39) := 'C88BF3F902D398D73D72C562AA80068057C7B021150083CB8B3CEA7A04A9799ECA6492D3BD99881C971C0F45E4203E8830B8AA57C30CCFEA39D97198E6CE52BCEE481B5590A16CAF14AC579CA56B0038FB86D664B3A58B4A7294E7828B1CFAFC051B8633';
wwv_flow_imp.g_varchar2_table(40) := '33D6342D5B57FEE65A5441E6D351A134335E8A0F45142F44A42B78FAE8F2D9AC35465CE59EED8F4E2377C957B9770832997200B8B78CB236BA78305E8A0FDD7605A3A00216226617B93BC1172FC9BDA82EC25F8446263C781D79DD45E4044FE36449489D';
wwv_flow_imp.g_varchar2_table(41) := '6963A035BCD954C6BAC8C997124A7BB97D6AE20D28702FC48F5DB23E8B6E2F468152368CBDF4E49B8C5DB4749C9F9B02B481AF8F362F6349389A2617000AFCE316AE53139760363F5EB6927EE1E2150FA9D177F0C54BE53AA20D5304C81E8AD76C754D03';
wwv_flow_imp.g_varchar2_table(42) := 'C0A9D7316066F3952FA49F1FB3FE24AA535BD1F2B7C8F5C43FFDC7CF0013E645DB79D19D1BA514E46D00000D9C49444154ABFC92C42C01F2540DFD313D2F1FF1F51A00BC3748DE087E6BAE3FD8BF92941ABFA5A3AB51EA6FFBF4B3A7E0D8CBAFD184F932';
wwv_flow_imp.g_varchar2_table(43) := '2E551C5CBE6C4D810638DDF16F077883C0ED9C58855271696A7382D600E03A67AA34ED318B0687FA60E78E8DB06C99F596D5E9D7CBA71826ADEC3E9FB73EB5C2E765F9F0F4274F5B67A8EBAEEB057C15136D30692808888DE671E53E535994A6121B7CD7';
wwv_flow_imp.g_varchar2_table(44) := '040044BAD5087E6BDA334C82FFE69B364086FCC7AF41987170F495F3663676FBA3AF8C519D32648B3A6788EE6803DA428AE86F964CEDD0567AA037501300A0C0CF38F736060406864931B266107690E0378F97F574985978F1D859968F5BE6C563AF5395';
wwv_flow_imp.g_varchar2_table(45) := 'D0DE65BDC63782B0006D8915085CFA02F50D33D50400A843312A68A67C33455648F8E05F3F3204376D31BED16952F6F65A003874D87871DDAC8BCB7E91DCAF38F2E2AB541D7C7CA9A71B75B6220D4130426CA3046483367B5F131042FA73701EADF3B151';
wwv_flow_imp.g_varchar2_table(46) := 'CCCE8706AC49880010B3DAEA32A6A39571ADB4C84473F999AB74A9D3A4DFB87E356C19B5BEAF6996D7D7D541579731A24ECFCC027EEDD9AC8BCB1E759AC9CF5275BABBBAA0BE0EBBB6DCE73711DB10E094886CF09A007D40B21E3FC58E77911676157A29';
wwv_flow_imp.g_varchar2_table(47) := '2499624E2CEFB225AAB9562EA1F5389C2737B8A627AD8BC60D1BD6B0AF2BDB355DB17C192B7EFEF019968F4BE6B983AF315556AEB0746585A50C027CFD3AE32BD258843E98A79F53C7238924D69D120CA3210D1100402EC92016FFF01181496E3564885C';
wwv_flow_imp.g_varchar2_table(48) := 'F08E6E1C76D56DA0EF7A56FFF85347593E2E99DD7B0F3355860696B3BC5D66CBE6D53034D8C7AA26272E02FA84158864140E4622E282A209150071F0190E5C78DA2F96DE97EDECEC809DDC05AF93A33B722D90CBB5D3EA574F8FC1C5CBD61FCCA385116E';
wwv_flow_imp.g_varchar2_table(49) := '70FA3376C1389B7591A95A4B4B93A7363BB76D808E5C8ED2A12F703A440F6A6C132A00E2E05B04E1EC8C75A36B7453E59CDF49CFA18195ACEAB1278FB37CD499A7F65917E683FD2B84D5B961F31A469B8FCD1FD9662A85924915007074F7F21AFEB18BC5';
wwv_flow_imp.g_varchar2_table(50) := 'C502256B696E8215CBBB69DE7553623CD0771D237B78F70B802B2FAC20A20CFE15995D7B0E32E903FD968EACD021B36A452FB4B434D35AF449A1605C44D382B86E4A7DA14ABD1801A07A937074F7E23237677DA27C801BD15DDB9518E397DBBABB3B29E9';
wwv_flow_imp.g_varchar2_table(51) := '5B57C6E1D9E7A3BF18DEF7DC19405D50A99E9E2E682E7D83148F45525F9F75C6989BB57C23D236129A525FA8929D2A008838A5306F8D72FDABAC0B5B91B648B366B81F7734FDF2A1E7E83ECACDCF1F7896891F596DE9C60A3D327D2B97318A8582DBDF15';
wwv_flow_imp.g_varchar2_table(52) := '636429CA146BE34E30DF6378AA378F73B956332BBC1F1AB81E9AC8D4091BE0C36CA7CFAA793608F9C9A6DF9DBA0C274E197F4F00A73203DC144D945727E783C505F90F6939CD489CCA45F50A872E53DB00306E1681D4BF4C26031BD60EB336F73FF802CB';
wwv_flow_imp.g_varchar2_table(53) := '8B66549DC57FFDB035F7DFB06E183219F9B0CBD21B6686E6FCE06094786F9D6C712AF7E6182E45CD4D81C88277D51E1E1E5A010DF5C6CBF28F3F79182E5CB21EA213612E1FA6955CCF5D1887C77F7B8456343636C0F0A03597A785829BBAAC1502C590BF';
wwv_flow_imp.g_varchar2_table(54) := '25AAC20F82663A9259D63B92E88AA51E68A8AF839191415ABCB85884EFFEF0499AF7BDF1D1F05BDFDFC3B0BC766408EAB891DC07BB489AC4E12CA101E0B3EBD7AFED071C79B1F9B3075E86A3C72F62369474F8E8181C3A728ACA6A6868807523D65D5D5A';
wwv_flow_imp.g_varchar2_table(55) := 'A837C21E500480386059D866258438051ADDBC8EF1FAF63D7B42B92F80DFFBFCCEBD7B98DCAD5BD6417D5D523E7F52523B0E739F922A8A0010238B4A8685B15B4DAE05CCFB02F878C4134F5B77648392BFE78913F0DA19E36CD3D5D5094303FEE6FE10E5';
wwv_flow_imp.g_varchar2_table(56) := 'BF30C74B8FD0AC04804703EA37111A4A98FECDB6AD1B9891DFBE67174C4C5AF7195885A2CCD5F13C7CF707BB19B71D4B9F61AA857E91B5D1036C9500F06840BD2F424309D3BFE9EE6C077C9A142D9D9C9C81AF7E73176603495FF9C6C3803290F9F0501F';
wwv_flow_imp.g_varchar2_table(57) := '7411D9986729D27EF1279CE92E9A512CA61200A28A683AE68116EEF18303CF1F87DD8FAB7F50EEE13DC7D8852F0A967DE401DB049B6487E660B511E55E9B0050348A148B45D87FF01578F9B8F12AA2E9F46F7DEF11B8A4F071E931729F01A757267FDCBF';
wwv_flow_imp.g_varchar2_table(58) := '7CFC34958D3AE0B14EFE3C904800788F351E11EECDC0D39BF385023CF1F46138F39AF1280236C894BEC73F3B3B07FFF9955FC1DCBCFCA305C8874FF9B9027CFE4BBF84C2BCF104AB2903A04865A30EA80BDF26D579057DC7FB279100F0086F629F622F11';
wwv_flow_imp.g_varchar2_table(59) := '8EFC6F66661676EF3D006FBC61BC8482754DCD1DD0D5330859FC9C3A11FFEAE931F8EAFF5917AC48239B70C9F34B5F7F045E3F7B893645DE280365D102B2411D5017D4891C26E8E7DD8BB6C6F86C66CB8B1426120044EFC87E6F5D99805D7B9F85A9A969';
wwv_flow_imp.g_varchar2_table(60) := 'A6436BFB3268CB5D07996C1DB4779265C90C4100A97DEA9997E067BF3E4472FE7E3FB9FF05D8FFDCCBAC31F24619280B659A15A80BEA74E55A7CDE52337573DE1B3E72AE0FA72642008463A04A2967CFBF017B9F38007373C61FA1C0E948AE732534B774';
wwv_flow_imp.g_varchar2_table(61) := '3231F5F54DD0DAD6CB8EEFBDEF5138F492FCC7B40E1C3A0B3FFCF1638C4F6B7B2F206FB30065A26CD401CB50A73D8FED87736397F15027410F6405E96A9EECD8F133B06FFF11302F3AB3D97AE8E8EA8386C6CA47AA31381B9BDAA8CFC87532FCDBE77F04';
wwv_flow_imp.g_varchar2_table(62) := '0FEE7A09701D9F16BA6C90E6D78FBC049FFBC28F1915F26A6EE962C7660665E7BA5619D32E20570544D833CF1E2617E5D1BFA843D449C42F0000289EA445EC460CF87D078EC2D163279826756494EFE8EE87BAFA4656B634D396BB1EB275C613A358F7AD';
wwv_flow_imp.g_varchar2_table(63) := 'EFFD06FEF26FBF011FF9F89769BAF7477BB19826CC9BE548F3EDEFFF8696E30679B4E59663D636E159C1D0A589D5BF4474DD4F56A75077561845261EB31C57CB03004002AC7675895589D38AC79E3A0867CF5D60850D8D6D74E4CF66EB58995D2693C912';
wwv_flow_imp.g_varchar2_table(64) := 'BA7EA86F30DEB9B5A3F12AAB6F68A13C3219779FA22E1D4BCE46B83A85BA47BA429480B130000078756B32EA27A7F3F0E8E307E0CD37AD37BE9A5BBB20472E723319F780342D340313E7EF081C9C3699754E7BA4415A6CD341A737754EA465E5994C86E8';
wwv_flow_imp.g_varchar2_table(65) := 'B6B2EC7A0475C71522B4A58C581F300F680030575899CB6F8DC3A37BF793959E19A39004175D79E12E6E8D0AB12DCEDF11385DBD43D073DD08F490D4D2DACD1A63DE2C471AA4C5368C402283AB43A8ABD9045788D0165CBD32CBF4DEF2800680E50B9A3B';
wwv_flow_imp.g_varchar2_table(66) := 'F1EA79788CACF4CCCF732B3D1D2B815F7BA78431DEA0AEB9CE559021D33054136DD9F3F87E38795A7E350ADB2729899D9B2D8B3400882FAE4D4CC329121CFFBFFB193874D85A77C70BD00E72B1DBD0D842A892F5439D3BC87501DA606A7EF0D0CBF0F0EE';
wwv_flow_imp.g_varchar2_table(67) := '7D04086380369BE569DA7B5F769453D434007E7AFFA38069D7A3CFC00B2438A626AD9B5B7801DAD9D50F75750D898D0F5CA5421BEAB90BF1C9C9293878E818A0CD683BA6C41AE84BF14C59AB6CF961595D2A0F32A5698193713862B6772C27AB2F640AE1';
wwv_flow_imp.g_varchar2_table(68) := 'B1D2E3C443A49CD783CF8BB495A1C9101BF04C8017D55E72BCEA65E4268536A23F941D9D7B1A9B8D0FC2F21AE05A3ADEBC6AEF58015D3D43D0D8D4CE5707926F2037D0B2D97AC084F94084984CC9288717D59D643A872B59280F816E569B7B3BDF9875AA';
wwv_flow_imp.g_varchar2_table(69) := 'F671E3537353A0B6F6656C25A687ACC660EA208181AB2778C735AC0EC2E909AEF860C27CA0724BD3DE6C5D037D4C23D7B99202BDA764BFB947DF408DFDAB3900D458FF6A733D3CA001E0E1A0A0ABC9EC2468119ABF8B0734005C9C13465569761286282D';
wwv_flow_imp.g_varchar2_table(70) := 'C3C6031A00364E4976519A2015BC2D210220F8B0D2D309F4719ABC10BC2DA90240F0E30506984E69F240AA00E0DD31221011A1F196A4292C0F043F8E5BB2647335060091AE10A19175736DD3C7614871EAD51A0340CA03D1A997536EB688794E20D40010';
wwv_flow_imp.g_varchar2_table(71) := 'F15EB53461B577EAE5B0E427508E0640023B4DABACCE031A00EA7C994E4E299F566900A4336CD55995F269950000AAF340CA07107581A63945E20101005417C2D5C127129F68A10A3D1077560600AA8BF1B8DBA8F5D31E70F48001003D4C3B3A4857547A';
wwv_flow_imp.g_varchar2_table(72) := '2036E3A502450C0054DAA84B22F08082FE0C45EBD88C970A144915009212404E51AAA03F9D58A7A03C18EF24060022C11D8C8B52103B0933C1BEAFED4BAB35CD1F008474A956B5F2F63AB8CBFD91E6A330FBDA1F00C2D430363D5D9346C7C6FB412992C8';
wwv_flow_imp.g_varchar2_table(73) := '0F6345700222FE8F462A115C03BFE80697447E182B3A77D5402C466262B8830B2FCDDF1428122769A1DA036A3CC00FA01A006A7C5ACE451F85E3017E28F7295103C0A7E374B31878801FCA7DAA13330028B0A8E4080583438993DEA5D903310380BAB055';
wwv_flow_imp.g_varchar2_table(74) := '07A53477BFB62D5400A80BEFDAEA38EDB7E0FA5B1A00D574861E95FD756492FCE6CFC2E85A4903407746749DA525ABF7803400D4AB60C3B19AD38C0D3B5DA43DE0E481780240D5692602204520D2A96F75B98007E2090001C58548540149489841148148';
wwv_flow_imp.g_varchar2_table(75) := '43B0E4362AA00ACBA584C17B33DD00900C0A77F2E03BC35DBEDADAA8AC11964B09290AD41ABE849B42002CE19CBAC3E03B23752E4B80411A0009E824AD62701E882700F4601B5C8F6BCE651E300010B780A3F3BF323DFD1DC4CD2E7F56E856361E50D5B5';
wwv_flow_imp.g_varchar2_table(76) := '060054059C8DA27C912AA5799EAEF990EC72D5414165E87E53A0B3088B6AEC52D5B5060044B45540A34A6905AAD8B3F0DB23F6DC9495C6DE6F3E2D8D835DA102C0A79FC26B16871E09CF5A2D89784003803841FF6AD7031A00B5DBF7DA72E281640120A6';
wwv_flow_imp.g_varchar2_table(77) := '7374E247F95F9A6C91B73E362D92058034CDD153624B6C22D9A722BF070000FFFF7F45A310000000064944415403006C433288BB5D4F2F0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7884189538318941500)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC7D09981CC595E68BAABED4B7D43AD17D714A20212E81CCB1F3ADD783C70624818D041E3CDF2E92F0F81B76EDF93CE3B1CD32D85EEFCC7887';
wwv_flow_imp.g_varchar2_table(2) := '596C24648F6100894307B76D6C0E2190B90448E2D2810049806E74F5DD5D95132FABF2A8EAACAA3C222323AB5E7746656464C48BF7FEF7E2CFC8A3B212407F2121C042924B6281A01516044400C2A0CC17A4E51650D0E6E211642B0FDA20A2CABAAD8B98';
wwv_flow_imp.g_varchar2_table(3) := '230290150114B472907611F4721451A0171731170E01901314F07E85AAE022E8CB0399E0830C710887002AC6090821A550101013DFA1A8A6865031832C1C025003A132D1A242478298F8F61E03150677CC08A0C2BCA3876F542341EFBCF23E2A0CEE9811';
wwv_flow_imp.g_varchar2_table(4) := '408579A7F2865FD95BACCA21CC003A660460A85DEE6BD5C2A4DCF196679F6A87302200AFBE973236550B13AF2051FDB8204004E0D5533436BD225601F5A51C1542C19108201458CB49687C835B9E17E27554B0E34204604783F20E08C437B81D8CA1A23C';
wwv_flow_imp.g_varchar2_table(5) := '048800F200A14D42A092102002A8246F93AD84401E024400062074AA6B20517E6BF2ADE9D3FC4C3002282760E954373F36CA675B946FCB29DEB3DE0D4600A280CD2A53E9AB328CAF78BB34DF216518EFC10820DEEE554EFB328C2FE530F6A4905F87E413';
wwv_flow_imp.g_varchar2_table(6) := '87A74EE5562602908B37F5560908F8258E90B171124F04E0840A951102658540E12909114059393AE6C6148ED31818E6ACBC73A96C730A4F49880064FB82FA2B8C40E1382DDC46993DCECA3B972AA33408220035784E1D5849937C042842F21191BB5DA8';
wwv_flow_imp.g_varchar2_table(7) := '374104A03ACF1532BFBCCB551A7414216AC69A200250D3383F5A7DFBDBBFADBDE186475AAFBEE9E1915FBFE9D1B1D7FFF5E313172C5A3D75E1A2874FBF76C9EA33AFBB71CDD90B963C322B0EE9DA98E8290A4BF40DFA087D853E43DFA10FAFE6BE449FA2';
wwv_flow_imp.g_varchar2_table(8) := '6FFDC44439B7A94802F8DA8D8F4C5EB068EDDC854BD6DEBA60F1EA4779B0BCB560F19A4F79D20EF77575F7D6A58F54A7937B13E9D4EE547FDF87C0D8768D25DF651ADB9C4EC01BA0A53752520F03F40DFA087D853E43DFA10FD197E853F42DFA98A74F33';
wwv_flow_imp.g_varchar2_table(9) := '3E5FFDA81E033C16162C593DA99C077A21DB2A820016DCF4C80CEEF41FF2F4C282256BDA9389F407C0B4359AA6FD08805DC1836506009CC4132D9581C049199FB32BF418E0B1001ADB89B1C163641D5FFFE0BA456BCF2A17288AD951960470F5D50FD770';
wwv_flow_imp.g_varchar2_table(10) := '86BF9C3BF34E9E76433AFD1607E11F79BA183468E0EB8A5D54BA2EA09C1332B171098F91DBD24CDBC489E0C3058BD7DEBE70D1AA3FC398524E5F010A9515015C77D3C353AE5DB2E6A7556D499CB63FC5F159C2D3589E68C9224017E3B240B85969301140';
wwv_flow_imp.g_varchar2_table(11) := 'FB1B8D259EC1985AB878CD4F30C6DC348D4B9DD813C0D5373DDCB870F1EABFE26CFD623A9DDCC134F87B7E941B1D1707A8A927D144BE5F30A6382ADFC718BB76F1DAF57C667903C65E7EBDB86DC79A00162E5E7355752AF98A06ECDFF9B46D4EDCC017AA';
wwv_flow_imp.g_varchar2_table(12) := '2F8F5071F2840A13A796229218685FE0AADC5D9D4EAC5BB078F57FE3796597528A454A007EC3ECBAC5AB2E5DB078CDCB1AC05A60704629232B623F07A322EC54CA48360B80FD1E6311631262F8178800FC0E600327AF318B532E0EF60369483CCF655CC0';
wwv_flow_imp.g_varchar2_table(13) := '132DCA22A029AB9967C54A07FA05691E930B17ADBD0F63D4B3FC081B0422004DA2E25FBF69D585D5E9E466DEE5D779A24579044A8F1AE54D30147419E81AD3AEE331CAEF1E3CC267064663B5D781084096690B16ADFD4622AD1FF52BF2610D5938533F42';
wwv_flow_imp.g_varchar2_table(14) := '10980C5AFA4F18B342A40510E2A6A9E204A0313EE5FF0930ED3FB831353CD14208C401811A8CD9058BD6DCA6BAB2A11380DF89203E78C16FEDADE6007E9F275A2A1D01BF8114256E0C7EC063F83F3096A354A358DFA11380CBD3A71C1D2FBDE5F9AAEAB6';
wwv_flow_imp.g_varchar2_table(15) := 'C41AD0D8DC9C1DB451B908F8092415D0D2E01B556DC95518D32AA893AF43E80490DFA19BEDD1FB8FDC0BC0FE02E88F10280304F8E4E5ABA3F71DB95BA6296EFB528E00162C5AFD330DB46BDD1A40F50881382080770830B655D355290258B864CDCDC0D8';
wwv_flow_imp.g_varchar2_table(16) := 'F75403A9BCF589EBDC3A865EE1B1ADC77858AAF3A98657D1CA10C0C2C56B2ED234F8B95703A87E50047C444DD02E2BB83D8FF17FB9F6C6B5E13CB6EE83CB952000BC4ACA75C75B7D4AE863C4270D0D03095A0B4420C912DADD18F30265823D56BDC85562';
wwv_flow_imp.g_varchar2_table(17) := 'C0550F49E077F5277B515C465D4E4A32BA91DA87DF4091AA6419745602E729D9981766A9DF588D9C00AE5FBC761A30F65D61484428A884D323D4CCEADA6FA0581228E706819238F3985F78E3A3D31D65490CA4C8092005E91F731092126DE6DD85B39474';
wwv_flow_imp.g_varchar2_table(18) := '7A38DD92D40108C4C213492DD1EFFCA4A044F5232500FC820FE03BF90040A2CDBC375ACA1B81B81C4ED815A22F087AF5AB0002F00F76329DF867AF0A537D42A09C10E017047106ECD924FFA32EB72B4E004145793D7667FABB76C9EA2B79CB0B73D571BB';
wwv_flow_imp.g_varchar2_table(19) := 'C55BBAAD4AF50801B511B8E4DA456BBFE45545512380138028516E4DC8F4C73476B3DB1603EBB18145544208C41401C6B4BF73525D4694730270EA3ADCB205DF5A339EF770314FB410023908C808FA9C0ED5D8B8F8FAFFFEF0C47C553287CAFCD2C2DB7E';
wwv_flow_imp.g_varchar2_table(20) := 'F644420090826F72652BD4D7DC725A0A222023E80B761EDD0E96AA4EFE6514DD4740001A0EFC1BA23096FA2C3704CA8A2EBEC1EF85E1D890EA24E904B070C9DAF3B985780AC057B410024110903E5E82285BBCAD0613B363A3783DC17BA5138096D6AE14';
wwv_flow_imp.g_varchar2_table(21) := '6C03892B6304CA688897F492A681E7BB018650BF6BF904C0987423FD8243EDA247408B5E05691A30161201146151A904F0F5BF7EEC24AECB996121CA6587259AE41202A123C06700E75D7DE3C32DC23B2AC2A2520920D1DFFF456E5C68E3B4889DBC5B5A';
wwv_flow_imp.g_varchar2_table(22) := '0801E51160D589AA3F97A9A55402E0239F7ECD47A677A3EE8B3B3C6A15E2D63F03ED52AF3A07A92F950080C10CA0BFCA4140AB1C5385592A798C4823805B6EB925C1CF71423BFF17E6001244084488001F23D371ACF857C1DBB4CB130178139D6BC28E83';
wwv_flow_imp.g_varchar2_table(23) := '3370F00FCA2DA52D370804C1DD8D7CAAA31402F5DBF74E3FD9BF46DEA65D9E08C09BE85C13584AA3F3FF5C485C6F05C1DD7527545119045822E1FA5439A8D289A0025CB7679A34A35CEB441509011511D0D2D2C68A3402D0002680DF3F9A03FB458EDAC5';
wwv_flow_imp.g_varchar2_table(24) := '110106A7CA525B26018CB41BE5694C73F6B0B7A53C2150CE0868C0FC1F2C3D02238D0018400E01681E15CDA9CE85E56CD386220804F2AA223644AF060FEF9CB152482311E55208207B5BA34D84C2BA0C8A331D06F53E78E8AAA7541C351A921D33A1EB2E';
wwv_flow_imp.g_varchar2_table(25) := '8500DEDA737603B7A48A275A080142A03402D56FEE3DA9AE74B5E035A410C090743A99AB2A1DC273F1A02D42201781B6DEE135B925E16C492180549D96674C76AA985D85635A11A951F55B4425DA4508D811183866EC7B01446D4921002DADE5CD00B2EA';
wwv_flow_imp.g_varchar2_table(26) := '47351188AADFACD9B422044A215070CC946AE871BF1402E8AFEAA5F37F8F8EA1EA958D80EB311370362B8500205DE73C0310E0E380F60BD020A8089A8E0445B02CDBBB1D3301C3470A016869088D0034D5BCEF99913C3750CD62D22704048A8D1991DD39';
wwv_flow_imp.g_varchar2_table(27) := '1080F880ACA9CABF0828D204C56429C74885F1D17894612A5C83F6448640B575DD4CFC88B4AC722000F111DC6BF547394510E8ED6987A38777E909F38AA8A5901AE2C78127E3346BD61CA6260E04E0494DAA1C430470C0B79F380078F4C784F9DE9E8E18';
wwv_flow_imp.g_varchar2_table(28) := '5A12A6CA611E77C3D4DB9B6C22006F78C5BE762F3FF2B71FDF0F7CF45BB6681AB49FD80FB8CF2A149CAB8CF12418B481E244971001B84634CC89986B250255ECE93E01FAE0CF4A6968AC074CFA2692002706ACA36F8BFE883F7CA21151421E11806B37C4';
wwv_flow_imp.g_varchar2_table(29) := 'FB10D6D37D1C3AF8B4DF30B7A161105C3AE76C3D9924C077629D1E4E143C4B4B0520400450014EEEE9C2C17FD0B4B4A1A11E2EFDC22CA8ABADD113124163237E5F2B53254302C7331BF459D60824CADA3A320EFA7A3BA1A3DD1AFC4D4D8D70D9C599C16F';
wwv_flow_imp.g_varchar2_table(30) := 'C08344700927845C1238A8B735EAF85A4B9B3455C6F9852F1F946844045002A038EFEEEFEFC939E7C7C17FE99C99505B533DC0ACBA9A2A4012686E6E32F7E1F582547F809BB8D2C6A534A631B1892C23D8542280C83C196EC7E9743F9C38B6975FEC4FEB';
wwv_flow_imp.g_varchar2_table(31) := '1DD5D70F828BF9397F8DC3E0D72BF00F24812F5C341306D5D5F22DBC5190D665A4D3297D9B3E14404030A9120128E053D12A68FC8AFE89A37CF067076E5555157CE1C2198003BC545F5867CE853301DB60DDB44924B99127F840845D518A00811810406E';
wwv_flow_imp.g_varchar2_table(32) := 'E045801140ACA25DE3D3FE7D904A65A6EE8CEB7EE105674123BFEA0F2EFF9A9BEAE18273A703B6C526A9BC53092C53C02BA8868FA4BEE6DC6503EC0AAB20060420138E0230AB1F33A6E29DED87732EDECD9C71060C6B6B31F7BBCD8C183E18669C799A59';
wwv_flow_imp.g_varchar2_table(33) := 'BDAFB7033A3B3E37B7E39B51209E4A802732DC4A591B0302288116ED3611E8EBED82EEAE63E6F6C4F1A361E2B811E6B6D7CCA409A3601C9761B4EBEE3C027D7D5DC626AD6380402932A910022805430C3C5942458D9FEFB79FD86FD6C25B7A674D9F6A6E';
wwv_flow_imp.g_varchar2_table(34) := 'FBCD9CCD65E43C28743CF31D02BFF23CB52B75F8F2248C2A3B2150210450FE91845FE841124027B34402F0BC3F990CEE5E94311BAF077099281B2F0A769CB09E2BC0B2D052F9F3B62BE8C2AC143C42C2D48E64BB42A0A7EB38F4F5769A75679C790A3435';
wwv_flow_imp.g_varchar2_table(35) := '887BAB744B7303CC987E8A291FBF3484C92C08941139CA45CA0A64546C1A2B4E00E4D05291944EF5F18B7387CD6AA3460E8349E34799DBA232783D60D449C34D71380BC0D98059E03B2372762652966F8362D55071022087968A267DEAAF651EF6A9E6F7';
wwv_flow_imp.g_varchar2_table(36) := 'FBCF9919DEEF4A9E73D629807DA04E1AEFB3C3F6E5222CA3143F04142780F8012A53639C86F7F7759B5D4E9B36158A3DE96756F49941D9D3CE986AB6EEE3771DFA6CA71EE60ECA0843206C418A10004DF5BD3B5ACB99FAB7B6B68432F5CFD76BE2849160';
wwv_flow_imp.g_varchar2_table(37) := 'FFBE003E77905F87B6E38380220440537DAF21D3CD2FFCA553FD66B3593953FFF0F064C0E09C99D60342A9542FD0FB034C37C42E932500163BC5E3A6B04884354D83AECE232604F8C04F2BBF526F1640B833AAC1AD8D307EDC68B3BBAE4E7C4230DC3ECD';
wwv_flow_imp.g_varchar2_table(38) := 'CE282314812C0104759EC8F0166A9F32C282226C37A4BBEB2818F7FCB1FCC8B113F0E2CB9BA5A663C7DBB16B3DA5F94C046724FA067D7842A0D8C8F124C867E52C01F86C6D361319DEA650CA38208003BFBBF368CE9EA3478FC3810387A5A6A347AD478E';
wwv_flow_imp.g_varchar2_table(39) := '51992E3E23C19909E629B94720EA91238800DC1B4C358321D0D5750C347E0B2E9814F1AD91987ABA7349417C2F8A498CFAF02D000E22000120CA14D1D36DBDABEF9CB34F81EBBE7669A4E99CB34F36CDEFE6E4646E4499913530A33E7C0BC09808400088';
wwv_flow_imp.g_varchar2_table(40) := 'B244F4749F003CD2627FF85DFD257F7519CCFBCACC48D3E26F5E06A80BEA84D70294782EA00C0626E229231101E4A0AC76E4F4D88EB0E79F7B1A0C691D94A37D141B6D83EBE1DC59D6D387CACC02A20043709F3226324400394E9301794E87AE37FAFB7B';
wwv_flow_imp.g_varchar2_table(41) := '0093D1E0F2FF3AC3C846BEBEFC8B67993AE00C00BF9F6016C432A3C6814086164400310950FB9175D4C8369876DA0865343FF3F451307C78ABA98F5D57B3305699880F0412BB2702884160E255FF5E7EFE6FA87AC597CF05C6FF8DEDA8D7A8CB15979F67';
wwv_flow_imp.g_varchar2_table(42) := 'AA81D72ACC0DCA784620E4E7B86CFA30883101C8982081127F38AD3614A9ABAB854B2EB2BE0E9BC52C0000100049444154906394FB597FB2F71860F2D336BFCDA5734E869ADA6ABD1809ABAFB74BCFD387CA0868712600A632B24275EBB57DE3EE82734F';
wwv_flow_imp.g_varchar2_table(43) := '75F57AEF420A3CFDFCFBF0377FB712AEBAFE76F8F6DFFE464F98BFF9EF57C2D3CF6F2DD4AC64797D5D359CCB6F4B1A15FB7A3B8C2CAD154620C633001BAA65CE057D3DD6603AFBAC0936C3DD677B7A53F0AF4B9F8165FFFE7BD8FDC97EFCD50FABB1A6C1';
wwv_flow_imp.g_varchar2_table(44) := 'AE3DFBF9BEDFF13ACF426F9FBF1F023967C6445366AF8DB4CC42CA28874079104084670361730F7EDF1FA7D446E4CC98667D09C72873B3FED14FD7C2FA0D6F97ACBA7EC316F8E14F1F2959CFA9C28CE963CC62BC1380C92CA08C2B0464572A0F02908D9A';
wwv_flow_imp.g_varchar2_table(45) := 'ADBFB0B9C77E243D79CA18686ACCFC6C974D8592D9871F7D13B67FF08959EFD493C7C182AFFD17F8CEB7AFD413E6B1CCA8B07DC71E58FDC42663D3F5BAB5B90E264D3CC9AC6FD7DD2CA48C5208100128E58E81CAF4D9A6D2E79C3D65608512251FEF3902';
wwv_flow_imp.g_varchar2_table(46) := '0FAE596FD69A7DFEE9F0E52FCD8251235A00F0113E9E308F65B3CFB7BEE7BF72D50BB0FBD3A3E0F5EF9C99968E76DDBDCAA1FA7E10F03E1F2502F083B3A436F8D82FFE2C97D1DDCCE9E38CACEBF56FFFB805347E8E8F0DC68E1D0E179E67BDDD17CBECE9';
wwv_flow_imp.g_varchar2_table(47) := 'C2F34E85B16387E9455A3A0DBF7FA6F429835ED9F631F34C4B4722001B3001B3EE86B6F7F928114040C784D9BCDFF6D3DC8C3198346188E7EE76ED3E60B6997E3ABF80582C92F8BEE9A75B17F23EDEE3FDFDFF5326B6F189051794ED3565B3215B442B13';
wwv_flow_imp.g_varchar2_table(48) := '81DC016B163B64DCD774685CA48808A0083851EF4AA57A4C15268C1F09094E026681CBCCAE3D1601B40D692AD9CA5E67D76E7EB7A0648BDC0A55C9048C199D9945E09E54AA1757941C11B088D271B7844222000920FBEDC27EF41C9F9D9A7B95D5D6D66C';
wwv_flow_imp.g_varchar2_table(49) := '3571F51E01EB5833B8B5D16AEB213771FC08B3B67D1663167ACE583A796E4A0D8A22501E04103D911605D9EF4EFBE0193766A82F3153268E32DB7DB8EB90992F94F9F063EBA83F65927545BF507DA772BBAE761273AAEBAEAC4C1DECCEF8506B95070194';
wwv_flow_imp.g_varchar2_table(50) := 'E901C23E7D1E3BDAFBF93F46CE84F1C371A5A78D6F6D83CEAE3E3DEFF4D1D9D50BAFBFB9DDDC3579827524370B5D64C68EB174B59FC6B8685AB155A232DC4600C4B25139C1A95FFDC899BD7A8FFBC78E1E8CABBC549AF92EBD682AD4D7677E27B0A7BB17';
wwv_flow_imp.g_varchar2_table(51) := '1E7BF215E8EC1C785EDED9D9038F3EF10AF4F66408A2B171105C32676A5E7FEE36EDBAA653FDE65D0877ADA9964C046C04503A98642A165D5F6AE0904E5BEFFC472C860F6BC0555E2A4DDA835B06C1B7FEC79F9BED3EDB7B0896FEFA29F8C3739B61D396';
wwv_flow_imp.g_varchar2_table(52) := '8FF5F4F4B39B78D96F61EF3EEB37066F5EF217D0ECE3A123EC085F12826B23897B22500DDF187695C3DA4600E5608E081B4A0F2A11BD9492A1D92ED8D5D6D600E3FFA5DA14DA7FE1B913E08A2FCFCED9FDF63B1FC2B3EBDED2D33BEF7C94B3EFEAABE6C0';
wwv_flow_imp.g_varchar2_table(53) := 'ACB3ACC77A7376BAD8A8A94EE6D4B2DB92B3C3F306F3DC821A14478008A0383E91EDB50F9AA6C6FAC07ADC70ED0570DB0FAE8521836D77050CA9D97135B4AD45AFB360DEB9C61EDF6B7B3FE9B4BF2F17F9EE3C660D4BAB9B7550E98A9E6B84400036656D';
wwv_flow_imp.g_varchar2_table(54) := '59CF9A557803CD76FEDFD09039870F0AC9B45347C2FFFFA7EBE17BFF732E2CBCE6529833FB0C7E9E7FA6FE56612CFBB7FF7B3D601D10F0675C7740519A6D3683DB94BC229077EA23705C85400036656D59AF26577A7DFBA0696E0A3E0330F06C18540317';
wwv_flow_imp.g_varchar2_table(55) := 'CC1A0FF3BF3A13BEF3AD2FC2CD8BFF4C7FAB3096E177FA8D7A41D7CD4DD60B4BEDB604951B457B81E34D8CFA02C755080420C6466F520422E2ADE3D06A6BB6194063635D68FD8425B8A1A17C08A0FCA2CBF27A991080721C6D21EC33A7D9A6CD8D824E01';
wwv_flow_imp.g_varchar2_table(56) := '7CAAE2AB999DB4ECB6F81256C68D0A99268B74E24500E537CE0BF93FA7DCC7570072DAE76FC808AE64C27296669BCDE4EB42DBCE0858E839EF17551A2F029011B9A2900D2887312B04BA8A3CBDE7A71B4BB297D6DEC0EFEAB21E3662CC5F8F5EB4A3BAFE';
wwv_flow_imp.g_varchar2_table(57) := '10881701F8B331A6ADAC41D3D1D9AD800D963E6E94E9ECB2BEC9C8023CC3E0A62FAAE31F012200FFD885DA32C12CD774755B47D3503B1528BCA3C3222D96B06C11D845EC45A960007946052F38E8601F345DB6E9B44355258BF08B45866289449591A5B5';
wwv_flow_imp.g_varchar2_table(58) := '6208100128E610431DFBA0E9EC8ADF8F6C74DA4E5B18CB7D34D8B0B1BCD7DEAE99448505114054C897E89725AC4173E8F0F112B5D5DA9DE657FD8F1E6F37956215790AC04CFB55CEA84B00F1C02F34DF76775A6FE44DA7D270F073EBC7419C3A55E97873';
wwv_flow_imp.g_varchar2_table(59) := 'E0603BA0CE869E765B8CB24A5FAB627F510288740CAA14D152BDA541FBF17DD0DB631D41B1FB7DFB4FE0AA608AD457795AED3D903B63415BD02608E9572F55B23D0F0AE5378B1240C58EC108DDD67EFC001FFC038FF67BF759330251EA6D7AE733C0244A';
wwv_flow_imp.g_varchar2_table(60) := '9E21C7D0D53E307B7B3A38B1592F2835EA8A58539CFA47B12801F8174B2DFD20D07E7C3F1FFCD691BFAACABA7AFE99600278E9D58FE0D69F3DA4A797377EEC47DD826D3EDB774CDF8703D36E432F9FD5A08DFA4EFAF085809D547D09805C09D11240AE2E';
wwv_flow_imp.g_varchar2_table(61) := 'FEEC299356ED79D3FEB1634F8269674C35ADDBF9D13E332F22B375C767A69877B75A79B3304066E7877BCDD6D3A74D05B4C528280F12406A332CF2BE0ED22278CFB912A225805C5D82E012A06D612506F253E1BAFE15D0E0C4313CE7B7A6FD63468F8473';
wwv_flow_imp.g_varchar2_table(62) := 'CF3E05860EB15EDEB175FB6EE8E71703FDF793DB524BDB6CE157ED73F7FADFEAED4BC18E9DD6EF100E1DD2A2DB823619529104D0E6B0AE0918FD84B71E1819E1F515AEE444B8E2E320BDB0336D43246B48E1BAD90A1E5738F8F7435F6FEEE03F6FD6697C';
wwv_flow_imp.g_varchar2_table(63) := 'A2C6A0B9B91EAAB3A701FDFD29F868D7E71EE5CBAFBEF3E3C390CA1215EA8EEF3260DC1AB469D4C861A64268F38963FBF9F6409479212D921020029004F4C06E060E7E1C20385018637A75C607CED0616D7A1E3FB6EE087A1A10FE60B3EB386CB8A53B63';
wwv_flow_imp.g_varchar2_table(64) := '0C669F370DD046B405139100A2106D22028808FF767EC10F0780D1FD8811C3F501C218338AF4F5B0B6567D8D1FEF6FB3A6D6B8ED3DE5CA36DB172836F77BC8BCB7D5D271D8504B7714C1588604468C188A9B7A420C100B7DA3023E5433910820028F74B6';
wwv_flow_imp.g_varchar2_table(65) := '1FE257FBAD693F0E88D9E79D0E8C0D1C896DB6EB00EF6DDB1D8EB6822606F804E07BEF5B7714DAF8F97FBEC28C654860986D66D3CB6F11767658AF24CF6F43DBE1214004101EB68E927BBA8F437757E6361956183A7408CC3E771A2413CEAE1832B809AA';
wwv_flow_imp.g_varchar2_table(66) := 'ABABB12A1C3BD601788EAD6F88FC18C83BBEA47FF0E121E8CC7E0DB8B6B61606B7343ACA49261270D1F9D3016D372AE0D3823DDDC51F7632EAD25A1C02CE51274E3E49B221904EA7A0831FFD8DA286C606B8F0823321992CEE86B163ACDFF77BE9951D46';
wwv_flow_imp.g_varchar2_table(67) := '73716B413380975EFDC0D469EC989166DE2983365FC8AF093434D49BBB71668418990594091D81E291177AF795D541174E73B3B7DCF00AF99CD967417589C18F088DB5FDDCF6FA0DEF82C6FFB15C58123003409D9E7F718BA9D2D8D1C3CD7CA14C757515';
wwv_flow_imp.g_varchar2_table(68) := '5C347B06180F0B695A1ABA3AD4BFD351C89E52E52AEE2702F0E815BF632595EA03FB14F7B453264163F637FB4AA9803FD8515757A757FBFCC871787FBBE0476A05CC00DEDB7600DA4F74EA3AD6D6D5029EBAE81B253E9A1AEAE0D493279AB57A7A4EF0DB';
wwv_flow_imp.g_varchar2_table(69) := '8899DF27340B29131A0244001EA1F53B567A6CE7FD8306D5C1E4C92779EA799C6D4ABD218CD3004FDA0CACBCE195ED66E1C471DE6C9B3269342069E802F80CA9875F27D1F3F4113A024400A1439CE9A0AFCF7A45D6A40963C0FECAAF4C8DE29F63C65853';
wwv_flow_imp.g_varchar2_table(70) := 'EA757CAADDDD93FBE3A1C55B87BB177579E1A5B7CD4E46BB98FE9B957906AF074C1A3F86E7324B7F6FEE0B50FCCEBA32D2E8B31802B12300A1C120549803CC59F91ABFF897EAB75E92397C98D34F7D3BB4B715E115F5D6D616BD04AFB43FF7E2363DAFC2';
wwv_flow_imp.g_varchar2_table(71) := 'C7B3EBB79957FF5B5A9AA1B5D9E9978C8B6B3A7CB8F5CC403FC70AAF07182DFCCEBA8CF62AAC55D5A13401648358150384068350610E0865E5F7F7E7BED47370ABF3ED3107093945A74C1D676E3FFAD46B80F7DDCD828832A9741A1E7DF235B3F7D34F99';
wwv_flow_imp.g_varchar2_table(72) := '60E6BD645A5A9A72AA2309E414D04628089426806C1087D27B8508D5B49469694D6D8DE3033F66852299D1A38642FDA0CC4F6E1D3C78145E7B33A407838AE890BFEBD53776C3A1C39977153434D6C3A8516DF9555C6DE3DD10E36E0036D038B1E03A3E29';
wwv_flow_imp.g_varchar2_table(73) := '9E03A53401C4C703CA6A6A9FCE0ECA5ECDF7A32C630C4E9E3ADE6CBAE671EBC86B16FAC90498E5AD7DFC55B3C753A64C00C6FFCD028F19BC386A34B1636694F95D33BF0D3DB593D38B27955C54F64400F134D1050A6157B11D1CAA6C3F99E5A7DB09E346';
wwv_flow_imp.g_varchar2_table(74) := '424D4DE6C9C00F767E22E68D3E36FD4AE964AFBA71D31ED8F951E65D02A8D38471234A352FBA1F9F8DB02AD87BB24AFDE4C449F2D33B80CAAD3C11000119BD2BF18AF9D4C9D62CE057F73E2BF55A807110C07713FCEADE674C40A64EE5477F3E43310B28';
wwv_flow_imp.g_varchar2_table(75) := '130B043C114068161951155A07E52578F2E431E62CE0B3CF0EC1332F58F7E06559FAC7755BE1C081CCB97F6D6D2D4C99E8EDDEBF5D4F3AB0D8D1909B57830028023C791D2F984D3F7DAAD9E6BE079F87AE1E794FCF7574F5C2FD0FAE33FB9F7EC614A84A';
wwv_flow_imp.g_varchar2_table(76) := '5ABF6360EE709921FE770954806A8530762480429503F42FAF69AC95770FD3F8F123A0B13173BFBDBDBD0BEE7BC8BA18E75E8A8F9A9CACEF7DF065EBBE7F53238C1F1BECDCDF8716B169A28AA2DC6D8EAA381240A1CA8E12542B8CB5F2EEC164FC6AFBCC';
wwv_flow_imp.g_varchar2_table(77) := '19A79A0D7EF787D7E1DDEDF88A2DB32894CCDB5BF7C21F9E7DD3943D73E669669E32F143C09100E26746CC346662F41DDED6C2EFBB0F3785DDFECBA7423D15C0A9FFCF7FF1A4D9DFE8D123A06D70EE033CE64ECAC402012200196ECA1FF0256729F90D0A';
wwv_flow_imp.g_varchar2_table(78) := '2B396EEC4873E7A1C3C7E037F76F30B75D675C76F7EBFB5E8263C7ACDF2D18CB09C0751F54514904880064B8A5E480CF57C25D83BDFB3F87D736BE93D3F899E7DF82CDEF65EECDE7EC28B6E1A2BB37367F02EBD66FCE91F2FA1BEF02EA9053E87AC325EB';
wwv_flow_imp.g_varchar2_table(79) := 'B896A75EC53868440410072F39E8B8ED834FE04FAF6C02A747667F7EC79370F848E6BBF90E4D3D171D3CDC01FFFACB2706B44BA552BA0E3BB82E0376962C70C13A25655085A0081001044550727B4DD3E0F54DDBE09D77AD7BFF89441534B78E065CA33A';
wwv_flow_imp.g_varchar2_table(80) := '274E74C04F7EFE04E08F74E07690D4DDDB0FB7FDF3A3D0D199F93A33F661EF0B656FE1BABCC17542DD709B527C103009802664EA3BADAFBF1F5E7C790BECDEF5A9A96C325903CD83C74055751D34365BB7E33EFAF833B863F9B3663D3F197CCDD7FFFBE5';
wwv_flow_imp.g_varchar2_table(81) := '1F61CF2707CCE6D807F6857D62DFC68E8FB94EA85B5FBFF5C527631FAD5D22C05CD61358CD24009A900944355F945BC716A9D7D5D503CFAEDB08070F1E36A557D7D4F3C18F47FEA45E86037350FD603D8F1F2FBDFC2EAC7D2AF7BC1DCB07A402FDAE7E7C';
wwv_flow_imp.g_varchar2_table(82) := '13BCFEC656B3FAA086213AD160412291D4FB461D701B13EAF6FCFA370075C5ED4A4EBE6C8F60109A04E04B616A2416810201F0F99113F0CCBAD7A0A3C33AAFAFAD6B82A69651C058AE0B7190DA07E57D0F3C072FFCC97A5BAF93C2FCAC6240F1B3EBB7C3';
wwv_flow_imp.g_varchar2_table(83) := 'CA87ADA7FD50A69D5CB001F68D3AA02EB88DE9C489765DD72347E915DF8887EA29377A54D7B602F5FB74EF215875B3098500000DE749444154F7E246E8EDB51EF5AD6F688386A6E105D1C0697A2299F9C62056BAFDCE27E01F7EBC1656AE791DD63CF196';
wwv_flow_imp.g_varchar2_table(84) := '9E76ECB4EE14ECF8E053BD0CF7ADE075BE7FDB1AF8C5F2A7B0A99E5016CAD4371C3E5017D4C9D885BA3EBF7E23A0EE465939AC0B4C944A985680D54BB492B59B084016D23EFAC15F047EE5B52D60BFB88603B1AEBEB5A8B4CC917924303E4D372ABEB775';
wwv_flow_imp.g_varchar2_table(85) := '17AC7AE425B8FFA1757ADAB1D3BA8E8079A37C35AFF3FE36EB452328038FF228D390E5B4469D5037631FEA8CBA6FDBB1C7288AFDDADF50F6471BB2C022029081B4C7C8C1C1F3EAC6F7E0DDF7ADA93B0EC0667EA5BFA6D6DDEBC492FCE260CBE0B1E639BB';
wwv_flow_imp.g_varchar2_table(86) := '1F33ABAA6A0165246DB30928F287BA35B78C06663B2D79E7BD1DFA5D0BB4A948D3B2DA15276388006478CBC34100A7CF2F6CD8049F7CBACFD42C91ACE217DC3257FACD421719FD421D278DC6E69150C72F0E56D7344075CD203D251255A604CC1BE55807';
wwv_flow_imp.g_varchar2_table(87) := 'EB629B667E77016598155D64AA6AEA745D5167A33ADEB57861C366E8EB53E74DC6866E95BE8E80003C1E0ECBC1432E4D6EE7F7DA9FE3E7CE870F1F31AD4EE251B8750C2493D639BDB9D365A6A6B601EAF915FCA69691FCC2E1497AAAE677100032CC84F9';
wwv_flow_imp.g_varchar2_table(88) := 'A6964C39D6C1BAD8067CFEA1AECDA833D71DB27F870F7F0ECFBEB091EE1064F1506515010164824E1500A4E8E1C2E47DFB3F87E7D6BDCEAFF45BEFC4AFE647EC667E0467B67379B1FA669989B950D055C75979BC2ECE1C50F76A9D6878015FF02E06DECD';
wwv_flow_imp.g_varchar2_table(89) := 'D87FC022385EACE062D9A1A07242558A800084EA1F6B61F894DD9163EDF0FA9B5B61C32B9BF814D9BAD25F3BA8851FA9F985BCA08353D4D87685746E678C316EC328A8AD6B365BE329CE4B2FBFA5DB8CB6F7D8EE6EA8739D20D70E53791719E5ABE49946';
wwv_flow_imp.g_varchar2_table(90) := '0420C363B603CAE123C760CD63CFE9E9A9DFADE747FDD760F71EEB961CAA53DFD8060D8D43311B3CD9FA2E28CCE941808295BDEF68681AC64F41725F178E363FB7EE3578F2772FEA582026478E1EF32E9C5A7843202F1E8800BCC1E7AB364BB88319CFF7';
wwv_flow_imp.g_varchar2_table(91) := '71DA5C37A8D5573F5E1A31661D0ADCEAE7457E7EDD3A7EEB126D4BF2BB13F9FB9CB699ED4E82D37E2ACB20607931B3EDF5D35D647A954AF57310A8AA1E04AC4840E3EDB67A7EC46FE157DDABAA33BF029C2320848D6A7E61D0105B53D36064435DA36D2D';
wwv_flow_imp.g_varchar2_table(92) := '43C602CE70D0E6429D317ECDA39A6356683F955B08E41DD0AD1D2E7344002E810A520D2F88B5B64D84A6567EA53D9BF068D8DA361E860C9B0CCD7CE0D7F1737E90F887036C70DB04183C7422E0C094D835E00C076D46DB1103C4A2298B0BAE512F240188';
wwv_flow_imp.g_varchar2_table(93) := 'D95F1CD59543000C5245C1093A8F292A5C8D9D8CDB8883CE4838E81209EB5EBC102D791F5EE4307EA4654C4E0814D22BC131402C0C5C705DA86E4595F7B3DC1F940CC97839DEEF63C50920E83CA62438A17750520329152AC44C295846DC09E7E5E26346';
wwv_flow_imp.g_varchar2_table(94) := '887E0CA410801C63A0C89FC743631149B48B10908240A25B020168720800A41823C52DD44929042A946B4BC1E2757F557F8D94E7A6A5CC006419E31564AAEF0D0157633BEEA721AE8CF4869B9FDA2C51E2B4D98F5087367208A037613DDFEAA044F12219';
wwv_flow_imp.g_varchar2_table(95) := '1125A38FE2560ED81B2810C3B1271CA9032C8FB640112393DD657411B0637C9FF52A1BCFEE0D34125CF626A30F97AA18D50205A282F6187629B00E179D408E33D10936664C312533A1CE000CA057DD7A0DDED2E829A90D55200424202066885A8AE6E68C';
wwv_flow_imp.g_varchar2_table(96) := 'A8CF2DF5B8D5931D331E9B79AFAE138010951DFACE037A9F4395908BF23408B937124F08E808041F50D2C68A4E003286096320CD28DD09FA47704FE862E88310F082809701E51CA21F7BE92E485D9D00820870DB56D3B40808C0AD76542F14049C833B94';
wwv_flow_imp.g_varchar2_table(97) := 'AE622BD4892C241E2CA511006860BD603EB6DE22C53D21E014DC9E04A85F39140DD39AAF19801FBE9547002CB12914B0440AF583A0C8FE4916218008F81C2B1AB6F598121EEBFBAEAEA5D3EA1380570489307CC703352C8C80CCB1228D004E1EF536FE9A';
wwv_flow_imp.g_varchar2_table(98) := '65BAB0D931DCE39530626822A92C1D81CEEC5819D87108071C690470EBADB7F2C1CF760CB48A4A64201042ECC8505BE93EC2508EDF2D7B3B33561CA48770C0914600BA394C53FF34405754E08722234F136892EAA21481DC1F4C1A481D23520980A599F5';
wwv_flow_imp.g_varchar2_table(99) := '6B9350217F9534F2147169AC21D7588600981C30A51200A4B427B959A5FD23C978AE0B2D84804A0868A9EAE4E3BA42A547895E2DE887540258F1EB799F70BBB694549A572A59872A1002112200211CA478D86F79F01757E4BE233E641BA51200DAC234ED';
wwv_flow_imp.g_varchar2_table(100) := 'F7B8A64408C41A013E5A45EB1FC5D8904E000916170208C1C3A22326AEF242387AC6150ABBDE2CC11EB56FCBC84B2780FAF4E71BB861BB78527C618AEB1763F5885B9D9CB7FBD3E143363AED08B34C3A012C5FBE087F00EF9E308D22D9B908940B95A962';
wwv_flow_imp.g_varchar2_table(101) := '472EBAC2B6EE5E77EB6552DE0368D7583A01E89D27E16EBEA6E3000741C6522E40978B1D0E3EEF4FA653BF71280FBD28120258F9CB79780AF087D0AD53B183408731394320908A2A62AEBC4EDA53F72DBF6677146A464200686802D23FC375C5A5406358';
wwv_flow_imp.g_varchar2_table(102) := 'CED0F4A2A21C8D148E1201002440BB3D2A0B232380FB975D8D4F053E1D95E1D4AF180434316262236580A2C101783A3B1606889651101901A071098D7D0FD7945445207874876799CABAB9B79AA5937FEBBEB6F89A9112C0FD77CDDD0CA03D26DE2C9228';
wwv_flow_imp.g_varchar2_table(103) := '060101F35B318A38485140B7C02A688FAD587EE5DB0EC6492B0A4E0001414824D2DFE5D6B6F3448B0C0402FA4B868AB1E923C8248441472A9DFC4ED4B6062780202070EBEFBFF39A0F18831FF22C2D321008E82F192AAADA8748BD589A7DF7A1E557ED14';
wwv_flow_imp.g_varchar2_table(104) := '29D38FACE004E0A7D7BC36BD875277008397F28A69931028570436ACB86BEEB242C6C99CA4294100AB565D934AB0D4373920219F0AD0E18F634C4B9408E853FFC45F1653C16D948A200A250800C1C053010DB41B783ECD53488B08C842528DC446808026';
wwv_flow_imp.g_varchar2_table(105) := 'BBCF34D3E07A51537F11DA2B4300E8890796CD5FC349E01F304F8910081F01F7070411BAF06B5DDF59B16CDE2322648992A11401A0519C047E061AE0770570931221201401B943DEAE3AFBB7154BE745F6C49F5D137B5E390240E51AB5438BF8FA8F3CD1';
wwv_flow_imp.g_varchar2_table(106) := '4208084540C4B4D9AB42BCCF47A68ED8FCBFBCB693515F4902C0AF0C37A66BAE04A6AD950102F54108848780F65853BAE6BA82AFFA0EAF635792952400D47CF9F2AF74AE5C3A6F3E68F063DCA64408448580DF7E3506FF67E5B27957612CFB9511763B65';
wwv_flow_imp.g_varchar2_table(107) := '09206338D356DE35EF87A031BC6D92CA9495E9677427A7620155D50EB97AF502B0EB1E583AEFFB7CCDCF0040D9BF84B29AD9145B79D7DC7BD369ED2200B60DCAF54FE930F100BAAA7648D34B7B3BAD6917AD5C36778507D422AB1A0B0240741E5C3EFFD5';
wwv_flow_imp.g_varchar2_table(108) := '9AEE633378FE569EF0B5627C454BDC11907B600E152D8CC9DB1AD387673D78D77CE9EFF6F36B596C08000DBCE79E6F76AF5C36EF7FA7526C1A307802CB64A6320A5699B015ED4BDA81B9A8168577BAD8A3711B562712A9D3796CFE082F60BB68A34C15F7';
wwv_flow_imp.g_varchar2_table(109) := '04A050F43FF4ABB9DBF905C2AF7295E67024F12DC37C15FEC21D1D7E27D4436C10D080AD4B8336EB8165F3AEC6275963A3B84D51F704A0D95A29925DB16CDE06CEBA731883D95CA5FB78EAE1891642204C0430C656E0C1E78165732F7B70D9FCB7C2EC2C';
wwv_flow_imp.g_varchar2_table(110) := '6CD9EE09206C4D5CCBE7D0E7D55DB174DE2B9C08BEA1A56BC6F03B06F88695C8BF6699A7226DC61F810F79E47D0F638CC7DA7578F089BF4900020880657130D6D9CDD05685A7220F2CFFCA217EC7E05FB883A600685FE21ADDC9D5D8C3132D8480670478';
wwv_flow_imp.g_varchar2_table(111) := '038C9DA59AC6BEC8636A321FF4FF8431C6CB252D3C8243EE4900011803D25887ACB14BF12B97CD7F7AC5B279DFE28E1B97D0D80C7ED1105F3AB29EAF3B5C8AA06A958600038C8DF5DCEC1F412231136387A79B1EB86BAEC363E98C570B7B097F4C391040';
wwv_flow_imp.g_varchar2_table(112) := '00C302340D134A7CF720BF68F863EECC4BF8BA119836999F2ACC638CFD23E03B09356D13EF5FEAAFB2F2FE68890E81CF40F7B9F6981E031A9B974A27A6606CE831B26CDE6D2BEFBC0A63A288865A917D5E774537701C08208061019A7A852C48FD954BE7';
wwv_flow_imp.g_varchar2_table(113) := '7FC84F15D6AE583AF79695CBE65FB9F2AEF9C8F6A3B9F3595BF5A0BA9AEEC4E0BE446A543A911C97ACAA9EC483E564A6A5CED0987656220DB38025CEA1A41E06E81BF411FA0A34ED64F41DFA107D893E45DFA28F791A9DF1F9FC2BF518B86BEEDA87237D';
wwv_flow_imp.g_varchar2_table(114) := '3D577403C78100820CADF8B7BDE38ECB7BEEB9E7AAA3ABEEBC66DF83775EB9E7BE5F7CF5231E2C3B56DC75CD7B0F2C9DBFE5FEE5F3DE5CB9F4AA37E4A5B912FB926997F8BED037E823F415FA0C7D873E5CC57D893E45DF9A119A77D0CD1F82663DA9993C';
wwv_flow_imp.g_varchar2_table(115) := 'A524F44D041026C842FCA9466886095324B2958455BE522E0840481447E2E3C83B95EFCFC84D2605E28540610230C73D4571BC5C4ADA1202EE11284C0034EEDDA368D43449D328A0751C11A8249D0B134025A120CA56224D5148921C4908100148029ABA';
wwv_flow_imp.g_varchar2_table(116) := '210454448008C0AD57687AEF1629AA17230438015064BBF2174DEF5DC114F74A95A63F27008A6C994E27BA9589B6C27D2912089C001406A90C558B1DDD2A12A865170A8A04021140D945966083140954C1569591B8600C4D04106A28B8758EDB7AA12A5B';
wwv_flow_imp.g_varchar2_table(117) := '1EC20340194F008231341140A85E77EB1CB7F54255B63C843B415971A4E0DE954400EEB1A29A7145C08914E26A8B60BD890004034AE208813821A02601D0942D4E315416BA56AA116A12C080299B1323389555AA1BC96E42C01F026A12C0005B063002AF';
wwv_flow_imp.g_varchar2_table(118) := 'E154C68B692104544440D1E3554C0840458FFAD349D138F0670CB5728F80A2C72B2200F72E145253D13810625B5C8554B2DE44008A789F6606B21C4148DB912602B0A311619E6606B2C027A4ED481301D8D188459E8E60B170534C9424028889A32C35E3';
wwv_flow_imp.g_varchar2_table(119) := '7B045391BA2C5C2B33F79F000000FFFF6A75527D000000064944415403001C29AED42A0B798C0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7884189849609941500)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000004F1494441547801AC56DB6E5555141DABB4B448A185DE4821C4608A60D03789C4F809F801FA03BEEB13FAE61FF0A61F607C80686230D1044D2451345E3162F4C1';
wwv_flow_imp.g_varchar2_table(2) := '0026062A056A09B07BCEE9768C39E7DAB773401FD899D731C79A6BEEB5574F3AF6CA6B67CBC7A1AF567DCEFC473FAF67FE18EC29CDBA514C4D0005F969C6196BFA3208A9B58A8C446D496A316280D4A0789C3803A58147E8654F9A71904B44907D4E7D05';
wwv_flow_imp.g_varchar2_table(3) := 'AD33321C031037211C4D1919D2351AACC24692A241EB3DAB154341678004DF2091D8EE9E339F9FE54A722503DD3CE3D9ABB7C78A3A03C00E4E05E437F004F513804F4AD873B7DA3CC54AC58818434F2222466B0081C46D081F8559291A3D8BA9DA9479C0';
wwv_flow_imp.g_varchar2_table(4) := '99E7294955A91913EC483EC9D600DE444C45DE00F10EDABBCC571D7A546FF2847554940664A919811EB40610ECEA458F69B9BBB662D496FE5D60B0D1C62C139B4AB1349FA9DA56982A25628016AA4A5BA3ACF555A1BC8713C70FE3C4F387516E75871053';
wwv_flow_imp.g_varchar2_table(5) := '9AD911479F8CEA706380A4B8C287836450FE02BDDE7D3C7B743FA6A6B69B3EF7CC41F47B0F8CD335BE5268EC2E402A88BB8E858F435216448554E39A214ED1A51BF436B076F30E7EFBFD9AE9DADA1D0C7AEB6C07533722E7AB063ED644CB5D8968531F40';
wwv_flow_imp.g_varchar2_table(6) := '5C01D4E4AB113F08E2C482043D9BC53DBCF5C649BCFD66434F9DC4A9D75FC6E6E6FD9A9F123B252D79A4FA00BE8CC4C6C4F9BC89B213AD4FB97B3AE1E8CA128ACD014EBF7B1EA7DF398FA218E0C8CA22763E415A16D229391BF6315B0C109976CA61B584';
wwv_flow_imp.g_varchar2_table(7) := '6D28395D796AC9C2B5DBF7B1303F83858519DC5EBFC7DB9CB07268D16AFFCB58CFEAAFA0B1C40A8D5C4335D2F9BDD3962D2F4DE3C0F25E1C3C3087A545621C7CCFEC4EAB65C3AF90C3DA93D74CC6EAA419F9143557B96745D1AB882FBD70082F1E7F92B9';
wwv_flow_imp.g_varchar2_table(8) := 'D706FD3E6389F8BC3AEE04B88AD6C1EA0154741AAD2735D7F3A2B88BABD756596773DAF58D0758DF28E2BE96B8F2E70D140FEADF045F456296BA619C6BF50958A164DE28DFE3DFFEB1A71751145B5656F3BFAEFF03A9BA6D717D51943876641F7AF19BA0';
wwv_flow_imp.g_varchar2_table(9) := '7B2C9EC6750F514D49A74FBC3BD093CB8A47EB9EDDE3FCE60BD8333783AFBEBD3244BAF8DD55CCB37660791E33D371B065197F5F29BC467155030D114CA55905E7B8F6BB766E87DE68FFD21CDE3BF3257AFD4155DCEC0DF0FED98B58DE3767D8CCAE29F3';
wwv_flow_imp.g_varchar2_table(10) := '29E9C546F73302CA7C024D92167959D6321A8A7DEB34963039B9031F7E7C4965D30FCEFDC89FE429A42416E0966F6A6D73063E06D0674979802609DE20205B62460D4BFCF4CB1FF8FB561F1F7DF2333EBFF02B3EFBE232CE7D7A19376EF67089B5B2DCC2';
wwv_flow_imp.g_varchar2_table(11) := 'C39F68DA208C592C5CCA241C77639285E0EADA6D5CB87819376F6D617C621213DB67F1F5F7D7F1CD0FAB98989CC1F8F824565913475C5FEA935737807D1CAFAD0F209E940439A951989BA71994B31894D3D8B66DC23E05218C4FECA04E2934556D50EE42';
wwv_flow_imp.g_varchar2_table(12) := '1FB3F027D96996668994D48E7000A1D24E2531CF303D85808BEEB6CA3973DFB00D7223EC10BCC201D44ACABA630C862518BCB7AAC5A11A6806F92523C3A31FB1A4F04B9846B13BC374525F31021C0139D72CABB619BDE5F001729A026CDEC078D7AAF2D0';
wwv_flow_imp.g_varchar2_table(13) := '209A347B586C26AF4A7E7FE2CF55A7C64F908BCD6D1D4BE6DC0E57AD3864620EE2F5E8B90341FF849944DF1A4004575FC2BA2F70B0B656563543111B9EB1F02C5122A1E37FD8B4958C1C407DA47A6BF7E2D791A66A642C46D6DA893080DA4651BFE73588';
wwv_flow_imp.g_varchar2_table(14) := '7F010000FFFF48B7271500000006494441540300C585BE1100F90FF50000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7884188944839941499)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD07905CC979E7F9BD72DD5DDDD5DE378046C3FBC1600CC6491C8AB3D4512642D24AB71243C165ECE9A8D3DD29F6A4BBB88D55686F43A46E';
wwv_flow_imp.g_varchar2_table(2) := 'B52B893AE9246A97ABA524922239E4CCD00C6768C77030B08381F71E18B8463780B6E5DD665677036D2AF3BDAA7A36DFBF80EAAA7A99F9E5F7FDBE572FBF342F2BF0F1FFE595229E60807300E700CE019C033807FC750E04080F1000011000011000019F';
wwv_flow_imp.g_varchar2_table(3) := '11204200E03B97C360100001100001104000807300044000044000047C47801B8C11004E014F10000110000110F0190104003E7338CC05011000817204B47207714C51023366210098E180BF20E06E02B83ABBDB3F0A685754C006985019016703005CD4';
wwv_flow_imp.g_varchar2_table(4) := '2AF31672FB9700AECEFEF53D2C07019309CC89733600C0456DCE0F7805011000011000015B09381B00D86A2A2A0301100001100001BF1378683F0280872CF00E0440C0370430FCE81B57C350210104004234480001105097001620A9EB5B582623303F0D';
wwv_flow_imp.g_varchar2_table(5) := '01C07C1A780F022000022000023E218000C0278E869920A0240174E495742B8CB28AC042B9080016F2F0CC275CF73CE32A286A25014CE55B4917B215278000C0A30EC675CFA38E83DA20000220E01081C5D52200584C049F41000440000440C007041000';
wwv_flow_imp.g_varchar2_table(6) := 'F8C0C930110440000440C0EF0496DA8F006029131CF12801AC8BF0A8E3A0B6F708E0CBE63D9F95D1180140192838E44D025817E14DBF416B0F12C097CD734E2BA73002807254700C0440000440000414278000407107C33C100001100001BF13286F3F02';
wwv_flow_imp.g_varchar2_table(7) := '80F25C0C1DC53498214CC804028A13C078B8E20E56D63C040035B8165FFB1AE0A128082843005D01655CA9A82122B3100088C8E03808800008800008284C000180C2CE856920000220E06D021867ADDD7F62090800C46C90020220000220E028014CAF58';
wwv_flow_imp.g_varchar2_table(8) := '891F018095740DCAC6296E1014B2810008384300172967B89B50AB4C040200191D9BD230C865136854030220501D015CA4AAE3E6F25208005CEE20A80702200002200002D5119097420020E783541000011020C21038E1A11E010400EAF9141681000898';
wwv_flow_imp.g_varchar2_table(9) := '4D0043E06613853C1B08E8558100408F10D241000440000440404102080014742A4C020110000110F03B017DFB1100E833420E10000110000110508E000200E55C0A83400004400004FC4EC088FD08008C50F2491E2C74F689A361A63708E00BE90D3F79';
wwv_flow_imp.g_varchar2_table(10) := '584B04001E769ED9AA63A1B3D944210F046A20802F640DF0FC5ED498FD08008C71422E10000110000110508A000200A5DC0963400004400004FC4EC0A8FD08008C92423E10000110F03301AC4950CEFB08009473290C02011000010B08604D820550AD10';
wwv_flow_imp.g_varchar2_table(11) := '695C260200E3AC90130440000440000494218000401957C210100001100001BF13A8C47E040095D0425E100001100001105084000200451CA984195864A4841B610408808053042AAB17014065BC90DB4A02586464255DC80601100081050410002CC081';
wwv_flow_imp.g_varchar2_table(12) := '0F20000220000220E04D02956A8D00A05262C80F022000022000020A104000A080136102088000088080DF09546E3F0280CA99A10408800008800008789E000200CFBB100680000838460077AE38861E152F2450CD270400D550431910000110E00470E7';
wwv_flow_imp.g_varchar2_table(13) := '0AA780A747092000F0A8E3A03608800008800008CC10A8EE2F0280EAB8A114088000088080D709983D8563B63C8BF92200B01830C4830008800008B89480D9533866CB3388ADDA6C0800AA2587722000022000021E21E0B196D926AA08006C028D6A4000';
wwv_flow_imp.g_varchar2_table(14) := '044000049C22E0B1B1F98A30559F190140F5EC5012044000044000043C4B000180675D07C5410004400004FC4EA016FB1100D4420F6541000440000440C0A304100078D471501B0440000440C0EF046AB31F01406DFC501A044000044000043C49000180';
wwv_flow_imp.g_varchar2_table(15) := '27DD66A1D2582C6B215C880601100001F308D42A090140AD04552B8FDB6555F328EC0101100081B204100094C5828320000220E02001578FC4A197E0E09931AFEADADF2200A89D21248000088080B9045CDDC6BA3A3A31D70F8A4B4300A0B883611E0880';
wwv_flow_imp.g_varchar2_table(16) := '000880807A04CCB008018019142103044000044000043C46000180C71C0675410004400004FC4EC01CFB110098C3115240000440000440C05304100078CA5D50160440000440C0EF04CCB21F018059242107044000044000043C44000180879C05554100';
wwv_flow_imp.g_varchar2_table(17) := '04400004FC4EC03CFB110098C7129240000440000440C033047C1300F86EEB0A99C1B234CF9CBA501404400004FC47C04C8B7D1300B87A632D333D3A274B66B02C6DAE3C5E4100044000049426E09B0040692FC2381000011000011F1030D7440400E6F2';
wwv_flow_imp.g_varchar2_table(18) := '843410000110000110F0040104009E701394040110000110F03B01B3ED4700603651C803011000011000010F104000E00127414510F01E01AC34F59ECFA0B1BB0998AF1D0200F39942A2410296DE8D68A9708306FA3A1B1CE06BF7C3784F104000E00937';
wwv_flow_imp.g_varchar2_table(19) := 'A9A9A4A57D444B85ABE90F58A50E01845FEAF872CE122B5E11005841153241000440C04102887F1D846F77D535447B0800EC7616EA03011000011000818A084832D710ED21009070451208800008800008A84A000180AA9E855D2000022000024A10B0CA';
wwv_flow_imp.g_varchar2_table(20) := '0804005691855C1000011712A861BCD485D640251711A8612EDE292B100038451EF58200083840C08357690728A1CA2A0858165BCEEA62C1A98B0060962D5E40000440000440C0B5042C08301000706F5B105971B17882000880000880402D04AC2CAB76';
wwv_flow_imp.g_varchar2_table(21) := '0060B461B720B2B2D269900D02200002200002B512503B0040C35EEBF981F22000022000028E11B0B662B503006BD9413A0880000880808B08181DF47591CA8EAA8200C051FCA81C0440000440C02C02AA0DFA9AC54524070180880C8E830008800008F8';
wwv_flow_imp.g_varchar2_table(22) := '9A80EA230A08007C7D7AC3781000011000011101674714445A99771C0180792C2109044000044000043C43000180675C0545410004400004FC42C00E3B1100D84119758000088000088080CB082000709943A00E088000088080DF09D8633F02007B38A3';
wwv_flow_imp.g_varchar2_table(23) := '16100001100001107015010400AE72873F9551FD561B7F7A1556830008544BC0AE720800EC228D7A840454BFD54668381240C03602F896D986DA43152100F090B3A02A08800008544700E36CD57173A2947D752200B08F356A0201100001100001D71040';
wwv_flow_imp.g_varchar2_table(24) := '00E01A574011100001100001BF13B0D37E040076D2465D20000220E06202982870B1732C500D01800550211204400004BC42607EA3EFBEA582EED3C85ABFDA2B1D0180BDBC511B0880805102F35B26A3656CC8E752B5AAB6DCDD4DAC6AB4AB769325053D';
wwv_flow_imp.g_varchar2_table(25) := '1000B8FBF4B4C42B100A022040E4D2AFBE4BD5C219E31902E233C86E133C10002002B4FBA4407D2000022000025611704F9BE68100C02A27402E08800008789480AC0D91A579D45CD70E0799CAD37E619E0B00943CB7EDF73B6A040110F03201D928B22C';
wwv_flow_imp.g_varchar2_table(26) := 'CDB336E3CA6F85EB3C170028796E5BE159C8040110000110F00C012714F55C00E00424D40902200002200002AA11302F00C0088D6AE78637ECC179E70D3F414B10000109016792CC0B003036EF8C07FD5E2BCE3BBF9F0115D98F78B1225CC8AC3801F302';
wwv_flow_imp.g_varchar2_table(27) := '00C541C13C10304E0051897156F6E68467ECE58DDA8C11702A170200A7C8A35E8509A09FA9B073611A08284300018032AEF49221E88779C95BD0150440C04A02CEC94600E01C7B1FD78C1EB28F9D5FB1E9385B2A468602206088000200439890090440C0';
wwv_flow_imp.g_varchar2_table(28) := '2902182F728A3CEAB583809375200070923EEA06011000011000018708200070083CAA050110000110F03B0167ED4700E02C7FD40E022000022000028E104000E00876540A026E21801976FCD29C5BCE45FFE9E1B4C508009CF600EA07019B09148B454A';
wwv_flow_imp.g_varchar2_table(29) := '26C6686AE2164D8EDFA254729C0A85BCCD5AB8A93ADC67E0266F38A58B1FCF0204004E9D6DA817041C2090CBA56962EC034AC6EF533693A45C364589E97B2C10B8413CCD0195502508B88280FD6361CE9B8D00C0791F400310B08540263D4DD393C354C8';
wwv_flow_imp.g_varchar2_table(30) := 'E796D4C78F4D4DDC269E6749220E9425E0C71E63591038E8590208003CEB3A280E02C609F0DE7E7C6AB46CE33F27A5C8A601F86840261D9F3B845709013FF61825389054210137644700E0062F400710B090403A3559EAF9178B05DD5A0A851C4D4FDDA1';
wwv_flow_imp.g_varchar2_table(31) := '746A4A372F32584C00430C160386780400380740406102A9E444698EDF48E3FF0043B1C8CADCA55462FCC121BC71800086181C806E5795EEA80701803BFC002D40C06402454A25C74B0D79458DFFAC16BC4C227EAF74B7C0EC21BC800008284600018062';
wwv_flow_imp.g_varchar2_table(32) := '0E853920C009F0B97CFEE4EF6B7926E3F7293E7DB716113E298BEEBA4F1C6D8A996E118200C02D9EA8450FCC15D6424FA9B2453E7CCF7AEE2936F46F966169262B3E356A963845E5E04BA8A86395360B01800AEE45E743052F9A624332719F5206E7EE1B';
wwv_flow_imp.g_varchar2_table(33) := '1A22140C860DD59B4E4D528205168632231308808084807B921000B8C717D004046A205024DE4B37DAF8777676D0F3CFEDA09F66CF81FE6E43F572D908020CA1422610F0040104009E701394040131819961FF31E2BD7471AE8729DD9DEDB4F3894D148D';
wwv_flow_imp.g_varchar2_table(34) := '46A9BDB591B66F5B4BDDDD9D0F3348DECD0401F725399004022610507846C5043AA6894000601A4A0802012708CCDDB23766A8F2DE9E2E7AF6E96D541F7938F45F5F5747CFECDC427D7D5D8664A41263A5AD840D65462610A88600A635ABA15671190400';
wwv_flow_imp.g_varchar2_table(35) := '1523430110700701DEF3E7C3FE467BFE7D7DDDF4D4131B291058FAB50F0602B4E3910DB47C799F21E3922C08884F8D18CA8B4C361340EFD966E09554E7AEBC4BAF04EED20FDA800008942550A464E23E1BF637B6635F3F9BE7DFF9F8460A064365A5F183';
wwv_flow_imp.g_varchar2_table(36) := 'F57561DABE650DF5F7F7F08FBACF746A0A0B037529399001BD6707A07BB34A0400DEF41BB4F6398144FCBEE1D5FECB067A69E763ACF10F0475A945D8D4C0CEC737D180C120209518678188B1E907DDCA9101041427E036F31000B8CD23D007047408A453';
wwv_flow_imp.g_varchar2_table(37) := '9364F43EFF81811E7A7CC77A36ECAFDFF8CF551BD034DAB17D3DAD1CEC9F3B247DE54180517DA48290080220602B010400B6E2466520501B81D2AFFAF19DF98AFAE3BC037CD8FFB14D1434D0F35FAC55241CA26DA5E980EEC5494B3E178B85D25440369B';
wwv_flow_imp.g_varchar2_table(38) := '5C9286032000027304DCF78A00C07D3E8146205096403693A0D2C23B038DFFCAC165F4241BF6D734C98A30491257201C0AD1538F6FA6152B0C8C04309DA627EF1082004E0E4FFB09E807C4F6EBE4FE1A1100B8DF47D01004289FCF527C7A94F8CFF5EAE1';
wwv_flow_imp.g_varchar2_table(39) := '1860F3F78F6E5BAD3FEC6FE09AA9691A6DDFBA86060707F4AAA562214FC9E97B255D7533FB368301E8BE65538BE13AD16C2DA24D2AEBA818011E04008E7A059583803E01DEE84F4DDCA2423EA79BB9A7A783F822BE4015C3FE22E17C2460DBE635D4DDD5';
wwv_flow_imp.g_varchar2_table(40) := '2ECAF2E0782E97263E12C0A7051E1C34FB8DE062667635D6C8F3B4F2D6208154EB0908E24E0400D6A3470D20503501DE90F2617F238D7F734B333DB96323699AF98D4C241C2C05164D8D4DBAB6E45910109F1AA5229B16D0CD5C4D06C1C5AC1A51280302';
wwv_flow_imp.g_varchar2_table(41) := 'F61070672D0800DCE9176805022502F1E9BB94CD2C5E5CB7B481AFAB0BD3D38F6FA24824522A67C51F2EFBF11D1B28DAD0A02B3E939E26FE2B82BA1991010440C0310208001C438F8A41404E80DF5A974995DBE8676117381C09D1938F6DA1A6A6A85CA0';
wwv_flow_imp.g_varchar2_table(42) := '09A91DEDCDF4C8B60D140CEADF56C87F3888DFB26842B51001029E26E056E51100B8D533D09B50C88D0000100049444154CBD70432E93825E3FA3FBAA3691AEDD8B691CDCFB7D9C6ABBFB78DB63FB2814D35E85F3EF808065F17609B72A8080440C03001';
wwv_flow_imp.g_varchar2_table(43) := 'FD6FB06151C808022060068142215FBAAFBE582CE88AE3FBF72F1BE8D2CD67768695CB7B68C38655FA628B454A4C8D12B7493F337280808A04DC6B130200F7FA069AF990006FF4A72787A990CFEA5ABF66F5200D0EF6EAE6B32AC3A675CB69D5D0725DF1';
wwv_flow_imp.g_varchar2_table(44) := '7C04802F0A245A3875A15B10194000042C258000C052BC100E0295102896F6D5CF6553BA8506FABA69DBE621D2D83FDDCC9665D04A7B040CF477EBD690CDB0298DC4B86E3E640001D508B8D91E04006EF60E74F31581547292F8BEFA7A467775B4B239F8';
wwv_flow_imp.g_varchar2_table(45) := 'F5A469CE7F7D354DA327766CA44EA6939EDE7C4D433693D0CB86741000019B08387F05B1C9505403026E2690CF65962CFAD3CA28DC186DA4C7766C22FED3BD65921D39C4EF0878E2B1CDD4D2DCA45B3F5F14C86DD5CD880C20502D81725F9C6A65D55CCE';
wwv_flow_imp.g_varchar2_table(46) := 'DD021000B8DB3F3ED46EFE3CF1FCF7EAA2E00BE4E25323C4E7FFE75BB9D8FA6028444F3FB9991AA3F5F3B3B9E27DB4A18E1E7D6403D5E9EC43C0D73624E2775DA133945094C0E22F8EA2669A6196D201000241334E11BB65CCF7DAFCF776EB615F7DC9C4';
wwv_flow_imp.g_varchar2_table(47) := '18E5726969856CA49D9E787413B5B4E8F7B2A5822C4CE47B04ECD8B141B7866C26595AEBA09B111940C0ED04742E516E575FE9000081A0DB4F3FE8C737CA29BFD9CF4236EBD7ADA4FEFE8E85075DF8A9AFBB8386562ED3D58C073D99F4B46E3E64000157';
wwv_flow_imp.g_varchar2_table(48) := '13F07823A37400E08613C7E301A21B102AABC3CC70F8FD2543FF8B0D6E6969A6F56B074963FF16A7B9EDB3A669B46DF32A8AC574462AF8FE00F1FB5428E8FFC091DB6C843E202024A0CD4F71FF7B040016FBC8E301A2C574FC2B9ECFF7C7A747A958C84B';
wwv_flow_imp.g_varchar2_table(49) := '2184C3217AF2F14D1432B0F5AE54908D89A150881EDFB191F8AF08CAAA2D0540D3580F206384348F11F0D805DF9B0180C7A22C8F9DC250D70602C9C478991FF9595831EB4CD3E68D6BA9D9863DFE17D65CFBA7F6D6186DDFB65E5750261DA70CA6027439';
wwv_flow_imp.g_varchar2_table(50) := '2183F7087841636F06001E8BB2BC70224047FB08F04570A9A4FEA6382B070768F5509F7D8A995CD3F2E5DDB4ACBF4757AA63B7067AB123E1459D75CF0064708A80370300A768E1CBE7147965EAE573DEFC963F6273E032A362B1189B4B5F2DCBE2FA348D';
wwv_flow_imp.g_varchar2_table(51) := '34DAB17D3DB534C7A4BAF269901213692E0B12BDD891F0A2CE16B8CEFD22BDA12102804AFC842F5F25B490B70C81141BFAE7414099A4078742A1203DB67D1DF1B9F407073DFA86AF61D8B2650D452261A905FC36C85472429A078920E04E02DE6D181000';
wwv_flow_imp.g_varchar2_table(52) := 'B8F38C82560A12C8B0F9EE546A52D7B275EB86A8A3BD4598CF6B979BDEAE36DAB07E4868CF5C42227E4F773F84B9BC78759280D7CE40AB59694B2AF0CA0104005EF114F4F43481221BF2E70D9CDED07F3F9B335FB77AB9D4562F5E6ED60CF5536F4FA7D4';
wwv_flow_imp.g_varchar2_table(53) := '2ECE26191F632F05793EA43A4CC01B67A037B474D69508009CE58FDA7D41A04809D6BBE5B7BDC9CCADAFAFA72D1B87281850EFD2A5690136ADB19E9A62511902E2BF1AC8A749A499900802060838374E6140B9B259ECD71801405947E020089847800FFD';
wwv_flow_imp.g_varchar2_table(54) := 'A775E6B7F92D7F8F6DDF40310FDEF26794547D7D1D6DD9B0868241F96527991CA77C3E6B542CF281802204EC0FFC85DF44FB5551C487300304E6112814F2867EE277E5E032EAED699B5752CDB7FD7D1DB46259BFDC383E5D52DA20C8FE1E915C31A48280';
wwv_flow_imp.g_varchar2_table(55) := '3E012FE5100600F8EA79C98DD0D5AD0452067EE827D618A50DEB563213D40FBB354DA30DEB07D9284090D92BFE9FCD24D874404A9C01292000023513100600354B860010F039817C2E434656FDAF5D3B44D186886F68451BEA68CBA635BAF6F275137C8F';
wwv_flow_imp.g_varchar2_table(56) := '00DD8CC80002AE21E02D45100078CB5FD0D62304F8AAFF64E23E111BCE96A9DCDDDD45832BBA6459944C5BBDAA9F3A3A3AA4B6E573E9D2E249692624820008544D000140D5E8501004C404F86A76BEF84F9C8328100CD0B6CDAB29A0F9EF6BA891469B36';
wwv_flow_imp.g_varchar2_table(57) := '0C51381C9621A2746A0A7B03480921D14D04BCA68BFFAE3C1EF290E6215DA1EA4302BCF79F4AE8EFF5BF62F900B534CB6F8B7B2855BD77DD9DCDB46A48BEE701B79AEF10C899F2F7FE7D6255967F7D6F9DE5820000279B75C88D4B36CF0BE64932AEBD7F';
wwv_flow_imp.g_varchar2_table(58) := '73260D2CFC6B6A6AA28DEB06FD0B69D6F2F56B97515D5DDDECA7F22F19360AC04754CAA7FAE528BA03EEF7B4F73414040038D9BCE74A99C6F0A78C8E99697CB31FBD7BFE797D5B37AFF5D5C23F6E73B967381432BE2050673D4539F93806022020262008';
wwv_flow_imp.g_varchar2_table(59) := '00C40590020220202250A499E16AF956B63DBD3DD4DB23DEEB5F245DD5E383CBBBA9B3B35B6A5E219F636CF5A755160B5123F4C508DE62BFBAF1B317754200E045AF41675712C86653A5456B52E5348DB66E5EE5CB857F222E9AA6D1E68D2B751704A612';
wwv_flow_imp.g_varchar2_table(60) := 'E354E95A00359A4E35C21891FF71DC390208009C63EFDD9A713D2AEB3BBEE94FB128EFFDAF1A1AA496A686B2E5FD7CB0B3BD91D6AE199422E06C396369262482802304BC592902006FFACD22AD0DF6970C66B34849578ACDB1DE3F1F019029D7D212A3B5';
wwv_flow_imp.g_varchar2_table(61) := 'ABFB64597C9DB662591745A3F55206B82D508A078920501101040015E1523D33BAF6D57A98EF5AC7C6A7A5C5F95EFFD1FA30CB96C7B3B8984181EAEBC2B47CA09BD88C809063A190237E578030031240C001025EAD120180573D07BD5D4320939E263E02';
wwv_flow_imp.g_varchar2_table(62) := 'A0A7D0B9F31FD0ABDFDB433F7CF33DFAE15B07675EF97B3CE9076F1CA0EF7E7F0F9DBBF0010B8EE424F92840A1909767422A0880802E010400BA88900104C4048AC522A55393E20C8B52F2F93CC5E3498A4F27A8F4CADFE34989448A389B45B8CA7E2C16';
wwv_flow_imp.g_varchar2_table(63) := '0B948CDF6769988B6210F0DF7102DE55000180777D07CD5D4080F7FEF5E6FE5DA0A6722AA4D35394CF6595B30B0681809D041000D8491B75294780DF9AA63B66AD9CD52E30888DBCF03D175CA00954F039012F9B8F00C0CBDE83EE8E12C8A4E394CF671C';
wwv_flow_imp.g_varchar2_table(64) := 'D5C1CF9567D2D394CD26FD8C00B683404D041000D484CFBAC2588F6F1D5B3324F379E854B2F29DE9CCA81B326608701FA493C6D75FCC94C25F10309380B765210070A9FFB0BCC9A58E99552BC37AFFB96C6AF6135E9C2290CD2408770438451FF57A9D00';
wwv_flow_imp.g_varchar2_table(65) := '0200AF7B10FA3B40A048467EF0A7B1294ADDDD6D7856CBA0AB9D9A184399834BA30015DC852193853410A89480D7F32300F0BA07A1BFED04B2197ECB9A7C05FACFBEF0187DE93F7F8A3EFF179FA4FF8267550C3EFFFFFD4BFAC25FFF167DF423DBA53EE6';
wwv_flow_imp.g_varchar2_table(66) := 'B76116F2727F48052011047C4A0001804F1D0FB3AB27904A4E10EF798A243446EBE8A79F594F81D92DED3496114FA24A19107B44C241FAD80BDBA55B0417F2394AA7A7596EFC07013B0978BF2E0400DEF7A13B2DE0577B776A56935679D6D3CC66E25219';
wwv_flow_imp.g_varchar2_table(67) := '6B562FA335439DD23C48344EA0BFB799B66D199216E0A300C52256CE482121110416114000B008083E9A4440D16B713A35250514663DD6179EDF4ABCE72ACD8844C30438CB0FFFD42669FE021B05C06F04481121D164022A88B3340050B413A882DF6143';
wwv_flow_imp.g_varchar2_table(68) := '1504F2B90CA575169C7577B5D2E60D7D5548471119818D6B7B6870458F2C0BF1A9192245234FA9E5480481EA08581A00E0AB589D5350CA9D04B2D90415253F42C3A7FC3FF4DC566A6B91FFA4AD3BAD73B7568D8D11FAE967374B95CCE7339463419A3453';
wwv_flow_imp.g_varchar2_table(69) := '3589E8C954434DF1326A98676900A00622580102330432E9C4CC1BC1DF8E8E567A72877CAE5A5014877508F00595CF3FBB8E5A5A1AA539F9FE0CD20CD524A227530D3594F1000104001E7092122A7ABC1795CBA529CF9E325FF0856A83CB5A6559905603';
wwv_flow_imp.g_varchar2_table(70) := '81E6581D3DF9D83AA984D2C64079DC12288584C49A09A8220001802A9E74BB1D1EEF45A59393542C16849443C1003DF794BC711216468221029CF10BCFEB4F03E0D7190DE1442610200400380940408700DF6A36A3739F39BFF56FED2ADCFAA783B2E6E4';
wwv_flow_imp.g_varchar2_table(71) := 'E503ADB461FD4AB19C62913269F96D9AE2C24801012304D4C98300401D5FC2128B08E4B24969EF9F57FB91E7B7525334C2DFE2692181FABA10FDFC47E53B03727FF1A0CD4235201A0494208000400937C2082B09E8F528972DEBA26D9B06AC5401B26709';
wwv_flow_imp.g_varchar2_table(72) := '68A4D1239BFBA955B218904FD564D2F2FD1A66C5E105042A26A05281804AC658658B669560C8753D815C3645FC2953F4E927D65377A77C75BAAC3CD22A23C06F09FCC8F3F25180746A5A77D4A6B25A911B04D4238000C0804F3DBE7ECD8085C822229065';
wwv_flow_imp.g_varchar2_table(73) := 'C3FF85424E944C6DAD4DF4E48E55C27424984F80DF12F8C2F39B281C0E0B85F33B36F2B81B40C80709D51250AB1C0200B5FC096B4C2690D55950F6C8B6D5B466A8C3A45A116A1A05C9475C766C5F23CDCE6F099466589008F60B70E0832F082000F0859B';
wwv_flow_imp.g_varchar2_table(74) := '616435040A853CE5F21969D1271E35B3F76FDF6453BE50A474264F995C9E0A45EF357EA551800FC97F1F209BD15FBCF9D0B9F6B17F5827DE798D806AFA220050CDA3B0C73402A55FFD93348E03FDED34346856EFDF34B597081A9B48D1893377E8CBDF78';
wwv_flow_imp.g_varchar2_table(75) := '9FFEE35FFD883EF3E7AFD1BFFF936FB1E7CBF4EFFEF825F6FA6DFAE3CFBE4E7FFA376FD04BAF1EA363A787696C22B9448EDB0EAC5DDD4DF5F57542B5F22C78CB65D3C274248080DF0904FC0E00F68340390245D6F067F4EEFD1FEAA3BEEE58B9E28E1D9B';
wwv_flow_imp.g_varchar2_table(76) := 'EBCBF35EFDCDE1497AF15B87E83FFDE56BF4277FF1327DF3D577E9C0C15374F8E8053A75E61A9DBB708BCE5FBC4D274F5FA54347CED3BEFD27E8ABDF788BFEE84F5E64655EA797BF7B84AEDF9A70CC16BD8A1BA3117AF411F1080CFFDD865210A72708E9';
wwv_flow_imp.g_varchar2_table(77) := '206088807A991000A8E753586402816221477ABDC74D1B969B5093B922F840F69DD1697AE93B87E90F3FF3227DFD955DACA1BF4EC9A47C2A63BE163CF83977E13A7DE5EB3FA13FFEB36FD2CBAF1EA6D1FBEEDB5C87EF0CB863DBD07CD597BCE7D3004B0E';
wwv_flow_imp.g_varchar2_table(78) := 'E200088040890002801206FC0181850478C351946DFD1B0AD19A55DD0B0B39FC89F7FA8F9CB8419FF9D397E9C59777D1F844ED8DF6C8E8387DE51BEFD0A7FFE32BB46BDF25872D5C5AFD964DFDC47F857169CACC917C214B05DC0D3003037F6B22A06261';
wwv_flow_imp.g_varchar2_table(79) := '04002A7A1536D54C209B4D4A656CDD34485D1D4DD23C7626A6D2397AF5FBC7588FFD65BA797BCCF4AA6FDCBA477FFBDFBE4FDFFEDE51CAE50BA6CBAF5660677B23F5F6B48B8BB3A91C1ECC8933200504FC4B000180D5BEE763B256D701F9A61228F0E17F';
wwv_flow_imp.g_varchar2_table(80) := '9D5FFEDBB26905C59AEA4CADB75A61D3890CFDD337F6D217BFFA36150A73AB00AA95262E974E674B75FCC35776130F38C439ED4B0906357A76E70669853C982BB240409A0989202025A066220200ABFD6ADDF5D86ACD7D2B9FF7188B85BCD4FE4DEBFBA4';
wwv_flow_imp.g_varchar2_table(81) := 'E97625A63239FAFA370FD0EB3F3C645795F4BD1F1DA2AFBEBCDFB6FA641569A4D1638FAE242DA009B36533091618E584E9480001BF124000E057CFC36E2101DE601425F3FFAB867AA9BDDDF9E17F3EE7FFF6AEB3F4DA0FDE17DA625502AFF33B6CCAC12A';
wwv_flow_imp.g_varchar2_table(82) := 'F995C81D5CD64E4D51F156CCDC97F99CF1459095D48DBCFE20A0AA95080054F52CECAA9A402E9792965DB77A80BA3AA2D23C76249E39374C7FFFE5370D57D5D5D14CCF3DBD957EE3D79EA7DFF99F7F9EFECFDFFDE5D293BFE7C79E7B7A0BB3ABD990BC22';
wwv_flow_imp.g_varchar2_table(83) := '1B52FFDACBEFD29193370CE5B732535D5D88B66E199456C17F21509A018920E0430255060018D7F6E1B9E20B932F904B6700001000494441540B6CE89F3F65C66EDCB08C0D3C6BB22C96A7DD1F4FD217FEE92D430BF2BA3A5BE8977EE119FAC4C73F423B';
wwv_flow_imp.g_varchar2_table(84) := '9F5843FD7D6D146D881033A2F4E4EFF9B19D4FAC2DE5F9A55F789A3A3B5A48EFC1D7047CE96BEF502299D5CB6A697A40D368E763ABA575E4300220E58344190175D3AA0C009CBDF8A9EB0E58E634815C96F5FE59EF56A4071FFA5FBDB253946CDBF10387';
wwv_flow_imp.g_varchar2_table(85) := '2ED3D56B23BAF53DB2750D7DE2377E8656AFEAA152834F3A0FF6D55EBDAA97FEE5C73F4C8F6C9537AA5C12D7E1CD5D67F85B479F5B36F6513028BE9C15F259CAB3A7A34AA27210701901F137C6658A421D10B0834056E7F6BF3543FDC46F3DB34317511D';
wwv_flow_imp.g_varchar2_table(86) := 'A3F7E2F4FA0F0E92244E29157D7AE7167AE1C35BC950C34F8B1EAC57FDC287B7D1D33B372F4A58FAF1DBAFEDA7FB0E6F1DDCD6DA402B96B12067A97AA52385629E2C9906600153A902FC519680CA86210050D9BBB0AD2202BC9798E3230092527CF7BFBA';
wwv_flow_imp.g_varchar2_table(87) := '485092C3FAA4C3C7AFE9DEEBFFE8236BE9999D6B6B56E6999DEB683B932513747F2C4E6FED3A2BCB62799AC6A29C271E93D8CBA2A56C46BEB743554A6236B42A6C28E40E020800AAF6830FBEF95AD5703C59309FCF49778DD3B4006DDFEAECF6BF53F10C';
wwv_flow_imp.g_varchar2_table(88) := 'BDBB573EE4DEDDDD4E3FF3A12DA6F9E0234C5657679B54DEDE03CE06005CB92776ACA480641A606671A7DDDF5BBBEBE324F0348F80DA92100054EDDFF9ADA3A25F7245CD12B93C9FCFB06175F12E776B56F753ACA95E54DC96E3C37726E9D6ED7BD2BA9E';
wwv_flow_imp.g_varchar2_table(89) := 'DDB9499A5E4DE2734FCB650E0FDFA71BB727AB116D5A99552BDA997F1A84F20A3CC02B88FD2B2C5853C2FCEB444D825018044C278000C014A4F8929B82D16121799D45626B57F551341A7654CB0B97EFD0D8B8788FFFEECE565A35D465BA8EAB86BA89DF';
wwv_flow_imp.g_varchar2_table(90) := '4D20129CC9E6E8C8F10F44C9B61CD7D8D56CE5608FB4AE42011B02490121710101D53FB0AF8CEA26C23EEB09A83154506023003256BD3D2D541F09C9B2589E76F9AA7CE5FFFA75D64D51AC5FB742685F3E5FA0CB57EF08D3ED48D048A3D52B7B48D3C4B5';
wwv_flow_imp.g_varchar2_table(91) := 'E575B6781697448A1A04D4B85699E50B04006691F4B51CC915D7235C8AC522E5D910B14CDDBEDE5659B22D69A9B47C47BB6503E6F7FEE70C5B3ED039F7B6ECEB9DD189B2C7ED3CB86279270583E2459A7AA33C76EA8ABA9C2050C9B5CA09FDECAD130180';
wwv_flow_imp.g_varchar2_table(92) := 'BDBC519B4B09E459EFBF28D9FE97ABDDE5825FFF4B26535C15E1B3ADB55198566B829EECA9C944AD55D45C7E0D9BFE08062401402E438582FC771E6A56020240C02304100078C45150D35A02FCF63F5900505F1FA1867A13E6FF6B1881CCB161F664322D';
wwv_flow_imp.g_varchar2_table(93) := '05D1D060DD14454383DCFE542A6D686742A901352676B43592261D01E00180C5EB00D0C9ACD18BEE28EE072D027E30123682801E811C9F1B66D300A27C6B57F753BD1901400D8D4320A0B1F96D4DA4E2CCF11A028C190192BF3AB2F385021B7ED7D14F22';
wwv_flow_imp.g_varchar2_table(94) := 'DE8CA4BABAA074B162814DF3E4D928801975096514852948000157114000E02A77401927081459C3AFD728AC1AEAA53A87170006348D0521755244C9947C8D80B4B04EA29EECC6680369EC9F8E184B9379FDFDBDEDD23A0A3A777B480B23D12704FC6126';
wwv_flow_imp.g_varchar2_table(95) := '02007FF819564A0914A51B00F1A27D3DAD2C0010CF2DF33C763C1B1AE40100DF95CF2A3DEEDD9F968A6E6E894AD3ED4A1C1AEC925695470020E58344FF104000E01F5FC352018162B120DD0048D302B4AC5FBE139E40B4E987EBEB225299376FC9370992';
wwv_flow_imp.g_varchar2_table(96) := '16D649D493DDD2D2A423C19EE4E503ED14098BD74214B017803D8EF0702D7E511D01805F3C0D3B85040A6C5E5898389BD0D6EA8EDE6D7F9F7C78FBDC859BB31A9BFF72FED275A9D0A115F29EB7B4B08989AB063B88AF9710892C94EE02C044BD880F8EFB';
wwv_flow_imp.g_varchar2_table(97) := '87000200257D8D8B5B256E2DE8F4083B3B9BA9BE2E5C8948CBF2AE5DD5236DDC4646EFD3E56B774DAFFFD295511A1911DFE7CF7BDCDBB7AE30BDDE6A0476B4472922F357B148C582DD5B02576309CA3843C03FB5FA3200D094F7AFFA169AE9C2824E00B0';
wwv_flow_imp.g_varchar2_table(98) := '724537451CFE05C0397B97F5B7D2DAD503731FCBBEEEDE7BA2ECF1AA0FB27872F73EB9CCDE9E0E5A33D45E751566160C8782D4DE16138AE4533E85D22880308B8D090CAE8DB5A12A10984F2030FF835FDEE32BE7174F1BB3536F0A60F940073545E573EF';
wwv_flow_imp.g_varchar2_table(99) := 'C66AAA3D575B4B3DED7C629D54D0E8E838BDF5CE49699E4A12DFF8C909BA7B57DCFBD734A2A79E5C471AFB57895C2BF30EF4754AC5E7F3D6DD2D21AD7849A2B6E4080E384BC04FB5FB3200F0938361AB3E8182CE08C080CEBCBB7E0DE6E6D8F9D82AEA66';
wwv_flow_imp.g_varchar2_table(100) := 'D31232A9478E5DA0BD072EC8B2184ADBB3FF3C1D3B71519AB7A5394A1F7B618B348FDD89837C3D028F4CCA54CC2600A86060DD4799A23804024A114000A0943B614CA50472B9B46E63B06CA0AD52B196E6EFEF89D1CFFEB3C774EBD877E024BDF1361BBA';
wwv_flow_imp.g_varchar2_table(101) := 'AF66C88BCD93BFF1F671DAFFDE29693DBC8D7DE1671EA3D666677F2679B19243835D24BC6382D9962F8D00540366714DF8AC16017F598300C05FFE86B58B08140B052A14C57BC30702016A77C91D00F355FFD033EB68597FC7FC4365DF1F63BDF72FBDF8';
wwv_flow_imp.g_varchar2_table(102) := '165DBE6A7C61205FF0F7C5AFBDCD7AFE97CACA9C7FB0AFA79DFEF92F6C9F7FC815EF0797B5513824BE1530CF46008A2C107085B250429700264A7411559501014055D85048150245D6F817240BC262B1180583EEFB9A74B445E9177F6EA721378C8E4ED0';
wwv_flow_imp.g_varchar2_table(103) := 'B75E7D97BEF28D77E9BD4397E9D6ED714A24D91C38EF00B34690BFBF796B9CA55DA2AF7CFD5DFAF677774BE7FCE72A8D4442F46BBFF21CEB698B1BDAB9BC76BFB6B5365058672F000400767BA5FAFAF8A95A7D69E325FD96D37D5736BF7900F63A4AA0D4';
wwv_flow_imp.g_varchar2_table(104) := 'F8B34650A4442C16254D7367FFE3C3CFADA55FFAC56744AA2F393E3C7C97DEDD738CBEF6D2DBF49FFFEE75FAEC5F7F8B3DBF5D7AFFE2CB6FB3B4E3347CC7D84881A669F43FFCB327E843CFAC5A528F1B0E8458D01689886FDD2C96823E342B6EF0157470';
wwv_flow_imp.g_varchar2_table(105) := '8E000200E7D8A3661710986908C48A441BEA5C1B00844301FA8D5F799C3E66603D80D8C2EA52763EB19E3EF12F7692C6FE5527C1FA5211364221AA852F04C40880888E5F8FFBCF6E0400FEF3392C9E47A050946F08D3D2DC40016D5E0197BD8D8483F4C9';
wwv_flow_imp.g_varchar2_table(106) := '8F3F4BCFFFD4565B34D3348D1E7B742DFDDEEF7C9482968031AF57DE502FB975938DFA14757C6F0B505402020E124000E0207C54ED02023A8D4057678C344B1A3AF36CE741C0EFFCAB0FD3AFFDF2B364E57A05DEA0F23AFEE0F77F9E789DE659305F9279';
wwv_flow_imp.g_varchar2_table(107) := 'D156BD2C00985F25DE830011F9110202003F7A1D363F20A0D70BE4C3C80DF5E2B9E407821C7EC31BE48FFFF327E97FFBD4CF516B6BA3A9DA68AC4DEEEE6EA1DFFE573FCBA61C9E602322EC80A93558232CDA5827155C2CC8477FA4859108020A10400060';
wwv_flow_imp.g_varchar2_table(108) := '9A13CD1BBA344D2508D22550D069041AA37564CD50B7AE6A5565F8F0B36BE9FFFD77BF4E1FFBE8E324DD0FDFA0F458AC817EEE679FA43FFDA38FD3879E5963B0943BB2F1110B9926C5A2F8F64F5939A4A948C09F36210030CDEFDEE8159966AE2282F446';
wwv_flow_imp.g_varchar2_table(109) := '00A20D11CF59DADFD34C9FFAC44FB146FB37E9A32F3C4E2D2D4DC41B4323D3033C4F5D5D98FA7A3B5810F124FDD1BFFD17F45BBFF92CB5C4EA3DC7A14EB208901B8311004EC1D927AE9ACEF24700E02C7FD4EE300115038039A483CB5AE9773EF953F40F';
wwv_flow_imp.g_varchar2_table(110) := '9FFB2DFAF41FFE3AFDFAAFFE343DF5C406DABA6925AD1EEA25BEBEA1BFB78DD6ACEAA36D9B87E8E99D1BE8E3FFE387E8CF3EF39BF4B77FFE0916443C4B432BDAE6C479EE35DAA03305A0B3FEC373067B5061B78C9B7A109D292A230030052384789580A6';
wwv_flow_imp.g_varchar2_table(111) := '731B5B8307470016FB82DBB8666507FDEA2F3E4AFFE65F7F8C3EFD07BF4C7FFE99DFA0FFFA97BF459FFBF34FD29F7DFAD7594FFF97E8FFFEDD8FD1AFFCFC765ADEDFBA5884273FF3E91B99E27AC19FAC2CD2BC4600A146398F2100284705C74060964028';
wwv_flow_imp.g_varchar2_table(112) := '149C7D8717AF118846C3D418158F02F0BD00080F9F10D02476FA370901807F7D0FCB49BF57E0853B00E0C8F204F81480A6892FFCC5A2BEFFCB4BC65110508300020035FC082BAA24A0D70B6CA877DF3EF7559AEABB62BD3D310AC8F6704000E0BB73A29C';
wwv_flow_imp.g_varchar2_table(113) := 'C17E3E8600C0CFDE87EDBA04EAEBC2BA7990C19D04226179F0A617FCB9D32A680502E6114000601E4B48528C001F3D0E47B006C0AB6E6DA80FEB8C00602320AFFAD63CBDFD2D090180BFFD0FEBA504349D7B04A48591E83081BABA10699A26D402330042';
wwv_flow_imp.g_varchar2_table(114) := '3448F0090104003E71B49E99E2CBA45E4975D343E12061A19877FD1B61A33761E9340016017AD7BBE668EE77290800FC7E06CCDA8F4BE12C88792FBC87082EF38078EC6DB160C47B46F278CC70A80B020609200030080AD9D424A09126342C9FCB93A689';
wwv_flow_imp.g_varchar2_table(115) := 'D3850591E00A02996C9E72F9BC8E2EF0AF0E208593611A02009C033E2620BFF89786FFF930808F0979D9F4542A47F99C6CA19FDCFF5EB61DBA1B27E0E7B3000180F1F3C43B39FD7C469BEC25DE8B345924C4D9442093CD49D7706070C72647B8B49A39B5';
wwv_flow_imp.g_varchar2_table(116) := 'FC3C09840060EE2C50E9D5CF6774A57ED46905782FB25291C8EF0E0263E3091D451029EB0042B2E204100028EE60579BE781EB6F3295753542282726303E91A4826421A0A679E004149B87949A08A0302780008053C0D319022E18A9D06B02100038736A';
wwv_flow_imp.g_varchar2_table(117) := '98516B2299A1E9784A224ACFFB92A2483248C0055F72839AFA311B02003F7A1D363F24A0D30B4CB246E46166BCF312814422235757C7F7F2C2483546C09D419631DDD5CF8500407D1FC34209014D935FA052E99CA43492DC4C20AE1700B85979E8060236';
wwv_flow_imp.g_varchar2_table(118) := '10400060036454E16602B2AF8046E90CD600B8D97B32DDF47C17D064BE9749469AB70940FB3902F806CC91C0AB2F096801D957A048BAC3C8BEA4E60DA35329F91480DCF7DEB0115A82402D046457BF5AE4A22C08788280A6D30B4400E009379655329E48';
wwv_flow_imp.g_varchar2_table(119) := '973D3E7750CFF773F9F0AA160158F390000280872CF0CE87040281A0D46ADE884CC5E53D49A900243A4680DF0520AB5CD3E4BE9795451A08A8400001800A5E840D5513D00B00EE8D4D13613BE0AAF93A59309190DD0248A4E77B277547DD561180DCF904';
wwv_flow_imp.g_varchar2_table(120) := '1000CCA781F7BE23A069F2AFC0ADDBF70977327BEFB42832AF4DC7E55300A4730788F7AC86C620501901F9D5AF3259C80D029E23A0E94C014C4C242897D3FB4539CF99ADBCC2F1449692494900C01A7F4D27F8531E925B0CD4EC5304352D24800060210F';
wwv_flow_imp.g_varchar2_table(121) := '1B3EA13F690364C355F046803F450532D90CD9B71700CE0D911F2A3D3E7A2F4EF9BC3870D388FD634140A57291DF020238ED2D806A4C240200639C4CCCA599280BA26A2590CB24D914BFF827630BF92CDD1999AAB51A83E5716E1804A59BED831B63D200';
wwv_flow_imp.g_varchar2_table(122) := 'A0582C50263DAD2B07195422005B16134000B098083EFB86402E97A6546A42D7DE91BB93BA7990C15D046EDE1AA3745ABE89532A3941591600BA4B73680302F6114000601F6BD4E42202FCC23F357E8B0A79FDAD7E47EF4E512AA39FCF45E6F95E955BC3';
wwv_flow_imp.g_varchar2_table(123) := '63D2911D0E88FB7E7A7298B2D924FF88A7E20460DE520208009632C111C50964D2718A4F8FE8361073186EDCBACF1A09F134C15C3EBCBA87C0C8A8FEC80ED7964F054C4FDEA16C26C13FE20902BE228000C057EE86B17CD83F3E3D6AA8E73F47EBFCC5DB';
wwv_flow_imp.g_varchar2_table(124) := 'B813600E86075E0B8522DDB9336658D362214FF1A951C2488061641ECC0895CB114000508E0A8E294980F7F2A6266E13BFE0576260B1FA23D900001000494441543C9E620100962A57C2CCC9BC53F134F35765BB37160A399A9E18A62CD60438E93AD46D';
wwv_flow_imp.g_varchar2_table(125) := '3301040036034775CE10E0BD3BDEF3AFB4F1E7DAE67239CA64C5B794F13C5E7C168A452AB0DEB2177597E93C3E91A27CA1F2291B3E1D10675343594C07C8F07A320D4A97278000A03C171C5588001FF6E7F3BC7CD1573566F186E1F6B03A77029C3A7787';
wwv_flow_imp.g_varchar2_table(126) := 'FEC35FFE883EF57F7C917EFBF7FF91BDFF219DBF74B71A34AE2C73E583FB6C94A7BA111B7E8E4C4F8D502E2BDF46D84EC37173A89DB4FD551702007FF9DB77D6F2DEDCF4E4306B106AEBC1DF1B8B2BC1EE246BFCFF9FFFF0753AF8FE29BA776F8CEEDE1D';
wwv_flow_imp.g_varchar2_table(127) := '67EF4FD3A7FFD34B74E6C2A812365EBF3956D508C09CF1C5429EA6D85451D625D301D5853273D6E095080C4404100088C8E0B8E709F09E7FBCC2057FE58C2E52918647C62997AF7C58B99C3C278FBDF2EA212A94D9212F9E48D11BEF9CAAA9E174D2AEF9';
wwv_flow_imp.g_varchar2_table(128) := '75DFBA3D4EF91A7DC5477DE2980E988F15EF152480004041A7C2242A0DE14E19BCCF3F10D028180C93F0C1E6CA6FDCBC4FC9A47C631961799724F039FF4B578685DADCBC7597EE8F7BFF9EF8DB2C58131AC912A2D13A2203DB0017F2399A9EBC4379174D';
wwv_flow_imp.g_varchar2_table(129) := '07101E1513400131010400623648F128816C26417C1E97F7E2F44CA86F68A09D8F6FA6B56B5690C6020151FE93A7AF5132EDEDCD8072B9029B0A118F62DCB879D7F341CE543CC3A636C4EB35B88FD7AF1BA4ED5B3753635354E4EE07C7F93934C9A690B2';
wwv_flow_imp.g_varchar2_table(130) := '2E990E78A018DE8080090410009800D15A119801AC84EFC3617FFDDE7A437D1D3DFEE846EAEBEBA215CB7B29266910D2E914DDB8656C73994AF4B5332F1BC82059CF3797CB131F25200F3FCE5D1CA54C46FC2B80D186282DEBEBA6552BBBE8D1ADEBA9BE';
wwv_flow_imp.g_varchar2_table(131) := 'AE5ED75ABE2620CEA692F8B9A59B19195C4600EAC808200090D171451AD6001B7503EFA5F1C55B7CE856AF4C5D5D1D3DB5F311EAE96A258DFD6B8C46A8B525262CC67B82FC0766841990E00A02C74EDEA0AC240068613E0E8743A4691AF574B7D1B34F6F';
wwv_flow_imp.g_varchar2_table(132) := 'A3705832FD336B55219F2D2D0C4410300B042F4A104000A0841B61046FFC792F8DF7D6F46844A30DF4EC53DBA8BDB5E941D6006B10DADB5A1E7C2EF7E6D295119A4E54B6C14C393938661D81D3676F100FD64435B4B536B3C6FFE165AFB5A5899E7E722B';
wwv_flow_imp.g_varchar2_table(133) := '353636888A3C38CECF2DBE26208BDF0E78C0C4ED6FA09F9CC0C36F823C1F5241C0B50478AF6C7AEA0EF15E9A9E92D1683D9BF3DF426DAD4B7BFB6D6D4B8FCD9777FCF4079448E84F2DCC2F83F7F61148A6B2347CE7BEB4C2563602B0384357672BEDD8BE';
wwv_flow_imp.g_varchar2_table(134) := '89EAD894D0E2B4C59FF93916E7FB04E4C4D30C8BCBE0B35D04305D5A296904009512437E5711C8F2057F93C3C47B677A8A35B0C6FF29D6DB6B1734F4B1C67A361C1C118A49C41374F7BE1AFB01088DF470C2E56B63944A8B37F0893535502CD650D6C2EE';
wwv_flow_imp.g_varchar2_table(135) := 'CE167AEEA947A88E4D0D95CD30EF209F62E2534D39DC1D308F8A1BDE6A8B94C0473D02B6070070919E4B906E9400BF00C7A7EFB29EBFFEEAFC86867A7A6EE7366A2BD3039CAB2F140A5173B3781420CFE681AF5CBB37971DAF2E2250A422F11D0E0B05F1';
wwv_flow_imp.g_varchar2_table(136) := '864F2DB126AA8F84845AB7B2E9003E35148B458579E61278C019C70F08CDE1C0AB4709D81E006090C6A3678ACBD4E6C3FEBC17C68764F5546B2CF5FCB7B1C6FDE19C7FB9329A16A0F6F6967249A563FCA27FF9EA88E76F072C19A3D81F7E87C3A9333789';
wwv_flow_imp.g_varchar2_table(137) := 'F81B816DADCCB7C1A0FC92C7A7861E63D3017CAA4820E6C1E17C3E437C4D403E8775210FA0B8E80D54D12720FF36E897470E10B09DC0CCB0FF1D76AD17DFD33EA714BFD7FBA927B72D58F0379756EEB59BCD070703E271AAE3A73EA0E9695CF0CBB173F2';
wwv_flow_imp.g_varchar2_table(138) := '582693A72BD7C49B1C9582BBB666432A76B437D3B36C3AA0DEC074000F0A79209AC5C240436C91C92D0466BAE20800DCE20FE86188402E9726BEDADF48CF9FF7E29EDBB995F8D0AE21E12C53475B138522E2DBC2EE8F8D2BB15B1E3355A9FFB747A62891';
wwv_flow_imp.g_varchar2_table(139) := '9812DA1464D33BB1A64661FAE284E658233DCDCE1D23650A851CF1E9801CD6042CC6E8E067542D2730D3C9410020A784541711E08D3FEF6D15F2FA73FE317601E7BDB8A60A2EFADCD47038448D0DE5178AF1F4029B63BE71DBDB1B02713B547A16F9FCFF';
wwv_flow_imp.g_varchar2_table(140) := 'D93B94CF89CF0BDE904724F3FFE578B4B31183C71EDD68E816411E90F273338FE980722871CCA5041000B8D431506B21817C3E4B89A951E243AE0B53967E8A3535D1934F6C21DE8B9B49D5665E0CFE6D65177E615636C77CE9F288301909F613602EA193';
wwv_flow_imp.g_varchar2_table(141) := '676E482BEEE61B3E55761A94E4F1E980A79ED84A0DD1FAD267D91FBEFF407C6A84F8B92ACB8734EB09A0066304100018E3845C8E1228CE0CB1B2E17F3D35A28D0DF4CCD3DBA8958D003CCC3B33DFF5F0B3FC5D5B6B3391266E2D2E5F1DA6BB6309C2C31D';
wwv_flow_imp.g_varchar2_table(142) := '04F8FCFFF90BB785CA689A469D6C5E5F234D984796C0A7909E79721B0B28E58B48B98C1C3B4793F17B54E451093F802708B8980002005B9D53594364AB6AAEAD6CB6F137B0C82AD6DC545ABCD564A0B72633978F1C84D89CB128CFE52BB768F88E78BE59';
wwv_flow_imp.g_varchar2_table(143) := '540EC7AD2170F5FA384D4D89FDC1A775DADAF41B6F99763C08E0D301CD317D399974BCB44E85D8D4844C26D2AC2200B946092000304ACA947CD5F5404CA9DAA34292F1314AA7C417F739B362CD8DB4F3B14DD42CF9419FB9BC7AAF4DD1066A976C0B9CCD';
wwv_flow_imp.g_varchar2_table(144) := 'A6E9D8A95B8487F3048AAC91DD77F0B274D83D1A8D52C4C07EFF7AD6F00DA49ED8B1914D0734E865A50C3B675349F1AF12EA0A400610B0810002001B20A38AEA0864D2D3944C8CE9166E6C6AA0E79F7D945AD808806E660319C2914069C85896F5149B73';
wwv_flow_imp.g_varchar2_table(145) := 'BE379E9465419A0D04D2993CED7BEF3C1B7217DF12DAD5D5419A66CEA5AEB53546CF3DB58D9A1AEB75AD4BB0A9007E0EEB664406530940987102E67C2B8CD7879C206088005F48159F1AD5CDCB7FC4E5D99DDB281289E8E6359A41238DFAFA3AA5D92F5D';
wwv_flow_imp.g_varchar2_table(146) := 'B949B787F54726A442905833812BD7C6E8DE3D7190180A05A9B7BBBDE67AE60BE053448FEFD8A27F7740B1483C08E0778ECC2F8FF720E016020800DCE209E8318F409152897169AF8E67E617F747B6AE237E8B17FF6CE6B32516A5C626F17C6F3693A6A3';
wwv_flow_imp.g_varchar2_table(147) := '27E52BCFCDD4475559B5AC8A29B00676DFFBD7A85010DFFED7DA12A38E1AE7FFCBB1E777076CDFBA960201F925B490CF5162FA2E13518BA5AC38FE1B24806C9510909FBD9548425E103089403693242343A73BB66FA4BE9E0E936A5D2846D302B4BCBF7B';
wwv_flow_imp.g_varchar2_table(148) := 'E1C1799F8AC5029D3E7B9DEEE16E8079542A7FAB555EE441894C364F070F5F7AF0B9DC9BDEDE2ED2DBFEB75C3923C77A7B3AE9D147D6EB66E5E7722E8B5F0FD405850CB6134000603B7254A8472019BFAFDBFBDFB87E88960D74E989AA297DF9B26E0AB2';
wwv_flow_imp.g_varchar2_table(149) := '216491904B576ED12D4C0388F0587EFCF2D531BA3B2AFE71262D1064C3FF6D96EA31B8A29756AF5AAE5B472AC947B4300AA00BAAC60C285E1901040095F1426E8B09947A4B39796FA9B7B79B36AC5F491AFB67A53ACD6C1AA0A951FCCB7099748A8E9D12';
wwv_flow_imp.g_varchar2_table(150) := 'DF7F6EA56E4ACB36D04EF2E1FF0387AE12BFEF5EC4A2A3AD9562CC87A274338EF37370EBA6D5D4DF270F4633E9381BD5C29A1133984386790402E689822410A88D001F564FC4C53D3A2EBD215A478F6C5E4D014DE31F2D7F0EF4F748EB387BEE06DDBD9F';
wwv_flow_imp.g_varchar2_table(151) := '90E6416285040CB8966FFE73E8D815A9E0156C0427C0A672A4994C480C0603F4C8B6B524DB3B8257938C8FB1912D03D10DCF8C67150450A4520208002A2586FC961148A726892F9A9255B0960DB7363535C8B2989AD6DDD546913AF11D06573E18A6EB37';
wwv_flow_imp.g_varchar2_table(152) := 'F1DB00A6423720ECF2B5311A1EE68BEBCA670E8543D4D7DB5E3ED182A3D1FA7A5ABB66502A992F56E4E7B834131241C0460208006C848DAAC404F2B90CA512F286B4910DC70F2EEF130BB120A5ADB5893ADADB84929389381D3CF28130DDBD0906BAD92E';
wwv_flow_imp.g_varchar2_table(153) := '559E0FFFBF77F81A0B16B3420D5B5B5AA8BE5E1CB8090BD690B06EF500D54982452E3A951897DEB5C0F3E0591D0194AA9C000280CA99A1840504D2E969DD0BE3964DAB2812095B50BB58249F6AE895DC69C0A72DAE5CBD4DF73CB729907787A2D3E91C1D';
wwv_flow_imp.g_varchar2_table(154) := '3C7C810DA78B37FFE92FEDE3606F90C3A70036AE5B293E9958CACC2800D6023014F8EF020208005CE004A840944DC7A518DA5A5B68A074519766B324B1B7BB95644B0EAEDF18A16BD7C72DA91B429712B8FCC118DD1E166F12156DA8A39E6E6B6E0F5DAA';
wwv_flow_imp.g_varchar2_table(155) := 'CDC223CB97F5B211A3D68507177DCA19F85D8B4545F051970032544320504D219401013309140A79CAE73342919AA6D11A36BFAAD9B0A0AB9C120DAC41E9ECEC2897543A164F2668F7FE4B942FB8BB57ADB3674DC916B7FFC9E50BB47BDF652AB27346A4';
wwv_flow_imp.g_varchar2_table(156) := '6B67673B3537D58B922D3D1E89846868E580B48E7C3E279DBE90164622089848000180893021AA3A02B96C4A5AB0B9394ABD5DF25E9554408D891A6934B8BC572CA558A45367AEB87E312053536C834752EE8D25E9ED774F4AB5EDEDB16FF15F3945FA7B';
wwv_flow_imp.g_varchar2_table(157) := 'DBA9AEAEAE5C52E9180F5EB23AE77C2923FE1826808CD5114000501D3794328D4091723A43A21DEDED6CEE3F645A8DD508EAEF6B975ED44746EED28143D7AB116D5B19150280DDFB2F135F2F22821689D4E90EC18BCA9A753C140EB129884EA138BE6E24';
wwv_flow_imp.g_varchar2_table(158) := 'AB73CE0B0B23A10202EE1E91ABC010CBB22200B00C2D041B21C087FF733ABDA1CEF61623A22CCD130E85A9B3433E0AF1DEA1F3343125DFC4C8522515171E4F6468D7DED344924866A0BF8B1A1A228E92E023467DBD9DC466AE847ACC04BD68A084802A4A';
wwv_flow_imp.g_varchar2_table(159) := '1065D64409383E4B0001C02C08BC3843A0C0E6437392F9FF602844ADAD4DCE28B7A8D615CBBB2910105F546EDC1CA67D07AF2D2AA5C04797B453878EDDA2EB37EE4881AE5CD14B1AFB27CD644362574733850241614D3CF02D16C47731080B2201044C24';
wwv_flow_imp.g_varchar2_table(160) := '8000C04498105509819956A5C07FC94DD2A36B6FE3F7738BE7532BA9B1D6BC5D9D6DD4D5D1261493C96468CFFEF394C9E585793C99A039AF753C99A537779D263E7F2ED2A6BDBD99DADB62A2645B8FD7D585A9B1A991840F76CEE7F9B92FCCB028C1053E';
wwv_flow_imp.g_varchar2_table(161) := '58A4916B3E4291EA092000A89E1D4AD64460E68A5690ACE6E6E2BB3A5A281474C7691A66A311832BFBB95AC2E7E52B37E8F829792F555818094202A7CF8DD0C9D3E25FFED3348D569556DFCF9C5742415525949159E6D062D1B198240060998B958C00CC';
wwv_flow_imp.g_varchar2_table(162) := 'C4CBAC14FE83807904DC716535CF1E48F21801598F8E5DD3A9A5B99134CDC0D5D626BBFB7B3AA85EB2DB5B22C957A99FA722FB67934ACA57934AE7E8DD7D17894F17898CE523457ABFDB202AAB7FBC4CEB5BE6D06239B1C6FAC587167C2E16151B295A60';
wwv_flow_imp.g_varchar2_table(163) := '9D5D1F504F2D041000D4420F656B265028CAE641350A858235D761A6806030486B75767B3B75F60A9DBD20DEA7DE4C7DFC20EBDA8D09DAF7DE19A9A94383FDAE19299A5334C8468CE6DE977BD51F0130106594138C6320609000020083A090CD1A027A23';
wwv_flow_imp.g_varchar2_table(164) := '00E1B0B3B7FF95B37AD58A5E8A46C53F133C313ECE7AAC97CB15C5B12A08EC7FFF0AE5253F11DDD814A5DEDEF62A245B5B241C9607AFFA6B00DC33F2651DA9DA821CEBF4F287640400FEF0B36BAD2C16E5178090CB460038C810EBD92D976D0CC4321D39';
wwv_flow_imp.g_varchar2_table(165) := '7E996EDC9E64EFF4FFCB09E8975739C7AD3B53B4FFE0592A4A468AD6AC5C46759188EB3044C2F2DFAD2856B208D075D699A5901F821CB358992F0701804BE8B72A0000100049444154F94C21B10202B20BBBA6698E6F00243265C54037F13DE745E97C63';
wwv_flow_imp.g_varchar2_table(166) := 'A07D078DFD4A202E81228A44EF1FB941C3927DFFC391100D0EF68A053898126601407DBD781D40A19027FE7450458F570DF56B2510A85500CA8340F50478DF973FCB4BD034CDD802406DA6BC58D24CBA997F9B63515A35B44C28B2C07A77BBF79F21BE80';
wwv_flow_imp.g_varchar2_table(167) := '4D98090952022377E3B46BDF59699E65037DC4EFCE9066722831100A507D7D9DB0F6221BFD2AB2204098010920603101040016038678310176FD1327B2944020C00200F646EFFF6CCB3F1B07E8E5362D7DE5603FD34F5CEB8D1BB7E9FB6F5E30AD3EBF09';
wwv_flow_imp.g_varchar2_table(168) := 'DA7FE803BA7C593C8A52C71AD7D53AB7653AC92C120A53301810AA5064D31AB85B4488E74182E81BF62003DE544D407C76562D120541C01F04EA22615ABEAC4F686C81F5EEDE7CE7380D8F4E0BF320A13C01BE7EE2C76F1D95CEFDF7F775956E132D2FC1';
wwv_flow_imp.g_varchar2_table(169) := 'F9A30DF5F23500857C56BAADB1F316B84383D9F8DE1DCA28A6050200C51C0A73EC25B06ECD000502E2D5DEB76E0DD3F7DF900F63DBABB1376A7B67EF25BA796B44AAEC8A811E69BAD38981D20896B8FFCA7BFFFCE9B49EDEACDF8D5A7B2F544100E0C6F3';
wwv_flow_imp.g_varchar2_table(170) := '083A7986404B7313B5B7B709F5E5C3BCEFEC394E57AE8F0BF3206121810B57EED3DBBB8E4B7BFF03ACF16F6F8F2D2C884F2020246047E32C0EF6846A399C8000C06107A07AAF13D068F56AF162406EDDC4C4247DF70727F95B3C750864B279FAF14FCED2';
wwv_flow_imp.g_varchar2_table(171) := 'BD7BF7A539D7AC5A4E010D972F292485132B37CD7B8D73E536565E02DFA0CA99A104082C20D0D7D54ABDBD9D0B8E2DF8502CD2EE7D27E8F4F9D10587F1612981B3174669D79E134B13E61DE9686FA50EF4FEE711C15B10A88E000280EAB8A114083C2010';
wwv_flow_imp.g_varchar2_table(172) := '0C0668EDEA41D2249D8C6C2645AF7CF7C8833278B394402299A5EFBD7192D2A9C4D2C4D923FCDEFA4D9B5693C6FECD1EC28BEF08C060B3082000308B24E4F89A40574733AD58D62F6570E2E4457AEFC80D691E3F271E3F3D4CEF1F3E2745B062453F7577';
wwv_flow_imp.g_varchar2_table(173) := '344BF320110440C01801C70300CD989EC80502AE26A0691A6DDAB8922275E28D5FB2D934BDF2EAFB54605302AE36C601E526A652F4326393CF6584B5D7D7D7D1AAD27DFFB86A0821F92001269A47C0F100C08EB599E6E182241010138836D4D39AA14171';
wwv_flow_imp.g_varchar2_table(174) := '069672E1E2357AEB5DFC501043B1E0FFA16337E9F215F1A63F3CF3C6F52BA9B9A981BFC5130440C004028E070026D8001120E01A02AB57F552737393501F7E5BE04BDF3E40C9744E98C76F097CCBDF6FBD76888A05F14F43B7B6B6D050A9F7EF373AB077';
wwv_flow_imp.g_varchar2_table(175) := '21017C329300020033694296EF0944C221DAB2692D119B1220C16364E40E7DEFC7F2B96E4151250FF34D7FF8864922E302C1006DDEB89A34F64F9407C74100042A278000A072662801025202BD3DAD34B8BC5F9AE75BAFEDA7E1119F6D115C66BEEFE295';
wwv_flow_imp.g_varchar2_table(176) := 'FBF4DA0F0F52A19017F2EAEFEBA3DEEE16613A12FC4300969A4B000180B93C210D04583F55A30DEB072910106F111C9F9EA4CFFDFD3BE4AB0581DAC293239ECCD2975EDC4F9313930B13E67D0A4742B479FD0A7664A670991882A5E13F08804035041000';
wwv_flow_imp.g_varchar2_table(177) := '54430D654040874053B49E56AD1A94E63A79EA027DEF8DF3D23C2A277EEFC767E8E419F9AF256E583B444DF316FECD84012A5331669B3F391863835CC609200030CE0A3941A02202EBD70C504CB220908A45FADACBBBE9DA0DFFFD4EC0990BA3F4FA0FDF';
wwv_flow_imp.g_varchar2_table(178) := 'A762D9857F33CD5BB4B1898656F655C4DC2F99ED1A0999F1845FA8FACF4E0400FEF3392CB689407D5D98D6AD594924591098884FD217BEB28F3239F11C3829F648A573F4C5AFEDA18989098165C512B2CD1B87281C0A09F2E0B01D048A765462B00E6433';
wwv_flow_imp.g_varchar2_table(179) := '9F000200F3994222083C2030D0D7417D7D3D0F3E977B73F2E479FAFE8FCF964B52F2D8375F3F49E72F5C91DAD6DFDF47CBFA3BA57990080220501B010400B5F14369109012088782D4DFDD26CDC3F706F8F28B6FD3F9CBF7A4F9AC4EB4A3B777F2EC1DFA';
wwv_flow_imp.g_varchar2_table(180) := 'C11B8788CD7E48CDE9EA68A58064E4445A18890A12804956104000600555C8048179048241FD99D47C3E5B1A16E73F8833AFA8AD6FF5B5AC4D1DBEF9D1DF7F65374D4D8A57FDCFD510D0EC0847E66AC32B08F8930002007FFA1D56DB40A048453A75F632';
wwv_flow_imp.g_varchar2_table(181) := '1D3C7CDA506D67CE5EA11FBE7D969552B3F1FBC6B78FD0B56B370CB13872FC1C9D643C8A7A430586A42193D709407F6B08A8150058DD85B1C60790AA20817C214F878F9EA773E7AFEA0E77CF995F2C16E8AB2FEDA673179D9D0A98D3C7CCD7D3E747D8D0';
wwv_flow_imp.g_varchar2_table(182) := 'FF412A945DF5BFB4A6226BF8CF9FBF42C74F5EA06C0EDB262F25842320503B01B50200353B4EB57B19126C2590CB6569DF819374F5DA4DC38DFF9C82B96C8ABEF2D25E9A8A8B7F156F2EAF575EF9D0FFE7FEDB9B944AA62B5299C50074F1F20D7AEFD029';
wwv_flow_imp.g_varchar2_table(183) := 'CA64D4E151110464262240B08A805A018055942017040C12181F9FA29FEC3A447746AAEFC59F3C75895EFBE149526197406EC33F7DFD3D92EDF5AF877678F81EEDDA7B9426267DB675B21E18A483408D041000D40810C541608EC0FDB109DA77F0044D4C';
wwv_flow_imp.g_varchar2_table(184) := '25E60E55FDFAD2B7DEA53DEF5DADBABC5B0AFEF89D0BF4A3B70ED5ACCEC4C434EDDD7F8C46EE8ED52C0B02BC4500DA5A47000180756C21D94704AEDF1CA65D7B8E50229132C5EA62B1407FF78F3F267EDB9C29021D1072FEF25DFAE257DFA49C4973F809';
wwv_flow_imp.g_varchar2_table(185) := '3685B0F7C071BA797BC4016B50A5EF08F8604D190200DF9DD530D84C027CA5FFD9F31FD0FB87CF503E5F3024BAAEBE991A1ADB2952D728CD3F3515A72F7CF92774EBCE94349F1B13C72753F4D9BFF901257502222D109C61511F3364463E97A7FD074FD1';
wwv_flow_imp.g_varchar2_table(186) := 'D90B1F100F920C1542260F137050751FAC294300E0E0F985AABD4D20CB1AA3E3272ED2E9B397A8503070B5D034AA8FB65163AC8B1AD86BB4A993780328A370F5DA2DFAEA2B07686ABAB20574329956A7F1457F7FF1B91FD1C8C8A8B4AA402044CD2DFD25';
wwv_flow_imp.g_varchar2_table(187) := '168D4D334CA405E6128B453A75FA229D3875997279FF6CA13C673E5E41C02C020800CC220939BE22904AA7E8D0E1D374F1F275D613D56FFC352D404DB16E8AB29EFF1C28DE0036F22080A5CD1D2BF7BA67DF49FACEF74FB0C6CED808433919761DCBB340';
wwv_flow_imp.g_varchar2_table(188) := 'E82B2F1D648DF325DD2A7900140C454AF9344D233E2AD2D4DC439A0E8F5201F6E7C2A50FE8E0FBA788DF75C13EE2BF82046092B504100058CB17D21524301D4FD0EEBD27D85CB4BC873B677A2018A2A6E65E36E4DF3477E8C16BA4AE89EA1A5A1E7C2EFB';
wwv_flow_imp.g_varchar2_table(189) := '86F5785F797537ED3D78AD6CB25B0EF2E99077F65CA4EFFDE880AE4AF5D156C663E91408E7514910706BF82EEDDA7B8C7087802E726400812504024B8EE00008808090C0E8BD717A7BD721D6E0189B970F06231463C3DCE14803891ED1C6360A47A2A2E4';
wwv_flow_imp.g_varchar2_table(190) := '99E32C08F8C217DF70F5A2C0B31746E9BFFEC38FA8C8460166942EFF3714AA5B3012B2381767D1DCB68C02C1F0E2A4B29FC7C626E9C0C1937467D47F3FAB5C168832076188D504021555E083559115F140665F11B879FB0EEDDE77943299AC21BB671AB2';
wwv_flow_imp.g_varchar2_table(191) := '010AEA36641A35B2E901BD066F726A9A3EFF8F6FD28DDB4BF7D2D79F8430A472D599C62692F4D9BF7E9DD23A1BF668812045635DAC1EF9C584336B6EED27BD85924C50E9FFD474820501C7E8E6F068E933FE800008E813A82C0070FA2AA36F0F728080E9';
wwv_flow_imp.g_varchar2_table(192) := '04F8D0F6D90BD75803738A0A0657FAF3862BD6D24B9A66EC2B16E00D63633B693AF96FDCB8435FFEFA1E9A985AB82850DE9C9A8E648140FE03467FF1B73FA67BF7F57BE00DD156E223000B04083E0402A152601431788740369BA703EF9DA00B978CFDDE';
wwv_flow_imp.g_varchar2_table(193) := '80A05AFDC39A7E16E4A89D0024584FC0D8D5C97A3D500308B892005FE97FF2D4053A75FA12B15178433A461B3B88CFF91355D652F0F9EF86681BE93DDE7BFF2C7DEBB52394610D9E5EDEF9E95A65EACC2F2A7CCF75F8DA370F12DFBD50986936A1AEBE99';
wwv_flow_imp.g_varchar2_table(194) := 'EA1B5A673F197BD15840D4C44647A24D1D44060CE03E3A71EA3C1D3D7E8E0A058BEE10404788F0508300020035FC082B2C209061C3D9878F9EA1F3178DF52835D68B6F6CEA22BEC0AD5A75EA1A5A884F1DE895FFCEF7F6D32BDF3D4AA9B4F11FCA99693F';
wwv_flow_imp.g_varchar2_table(195) := 'F55A2FE35102BFDDEF9BAF1DA5D77FF89E9EBA140A37B0DE7CA76E3E51867A1638F040803316E5993BCE83804B576ED2FB47CF513687DF1098E3E2AD57686B0701F70500C6AF3F76F0411D3E2530154FD23BBB8FD28D9BC6769DE30D136FA0EA1A9A6B22';
wwv_flow_imp.g_varchar2_table(196) := 'A6695AE976C140202497C35AB96F7C7317FDCDDFBD4DB7EF4C11DF735F5E8058075A23E9AE7CECBB170AB23F247FF0BAEE8F27E9FFFFFC9BF4F55776515167D11F5FDBC0F73E20D2974D92071F21E177087079926C0F92AE5F1FA677F61CA3E944F2C131';
wwv_flow_imp.g_varchar2_table(197) := 'BC0101107848C07D01805E07E5A1EE783747A0B6EBEA9C14BCCE12B833729FF6ED3B4A7CD1DDEC21E90BEFDDB6B40E18EAB94B05CD266A7C24A1B99B3436FC3D7B48F8B267FF49FA37FFFEABF4E237DFA7BD072FD3D50FEED1C46492C6C6130F9F13EC3D';
wwv_flow_imp.g_varchar2_table(198) := '7BB2D8825229F156C5857C9E0508598A27320FCBCECA19B9374D97AEDEA5DD072ED1975EDC47BFFF075FA2FDEF9D16EAF5208155CA1B7FBEA8EFC1B11ADE84D948424BDB720A85EB0D4999189FA2DD7B8E185A9F60482032D9420095D84320604F35A8C5';
wwv_flow_imp.g_varchar2_table(199) := '5202089A4CC25BA45BB747E9FD2367888F0018111AA98FB1F9FE6E32DA2B352293E7E10D5D69DE9B7FD079F215F02F7D6B37FDD95F7D877E8F35CC9FFC5FFF0BFD4FBFFBF987CFFF9DBD67CF5FFDC45F11B191039138BE88EEF7FEED97E9373FF5B98765';
wwv_flow_imp.g_varchar2_table(200) := '67E5FCF6BFFE3BFABFFEF0CBF4D9BF7E95BEF3FA01166418FBC1A368B49DB82DA23AAB39AE691AC55AFA0CDF21104FA468CFFE1374AB748700BE2CD53047193509200050D3AFB0AA62024536D77F9DF6BD7782F59217AEB01789AAAB6F66C3F55D1408E8';
wwv_flow_imp.g_varchar2_table(201) := '0CD78B04E81CE7F2F9DD043AD9CA26F3767EF1B36C46C1C15ACACE89E443F6B5AC87989353EE958F8EF08596750D3A9B28CD16CE66B36CC4E2049DBF74931D4110C020B8F83F54B38B000200BB48A31ED71228147274E8E8393A71EAA2311D590F94CF45';
wwv_flow_imp.g_varchar2_table(202) := 'F3A16D226BE75FF8A2C26A830072F0C11732F2AD7E17AA6046C3BB5046635327F12D8417D653FE130F6AF81D1DFC0E817CA1503E138E82808F08581700587B5DF4918B60AA9504F83EF2EF1D3A4BFC47778CD4A36901D6EBEF66C3CF4D46B2D79C470B04';
wwv_flow_imp.g_varchar2_table(203) := '89DF56C81BD49A85D92480CFCFF3E088EF6DB0B04A332E0A4B65F05B27F973615DE53F15591470E9CA2D3A72F40C65D8A840F95C38EA2401D46D1F01EB02808581BA7D16A12610304880EFE9FFF6BB87E9E6AD11432578E33F33F76C4FE33FA7145F5FC0';
wwv_flow_imp.g_varchar2_table(204) := '87BBBD301210A98F95E6E703164D8BCC3159FCCA47019A5B0728100C2D4E2AFBF9DAF53BF4EE9EA3944C8A1745962D888320A01001EB02008520C114F5088CDE1DA33DFB8FD1E464DC9071C1608462ADFDC47BB7E4C043D3346A8CF5105F18C803110754';
wwv_flow_imp.g_varchar2_table(205) := '9056A9CD8E5434367591A6397359E1BE8935F719BE1B637C628ADE7AF710DD1F9B94DA86443B09A02E3B0938F34DB5D342D405028B080CDF19A503874ED1F4B4B1FBC3C391466A6E1B20A35BD82EAACEB48F9AA69576D26B6AE9755C97F94685C20DC4D7';
wwv_flow_imp.g_varchar2_table(206) := '44F0057F9AB674887E7E5EABDF0743116A8C751B0E0252C934ED39708C8647EE11062DADF60EE4BB8D000200B77904FA584AE0E2E5EBB4F7C0494AA78CED10571F6D2B356EFF830B6700001000494441544EF56ACBC1E0B7D535B72DA396B6E5ACB1EB22';
wwv_flow_imp.g_varchar2_table(207) := 'BE129E37C2BC174E9A850D30931D08844A8D2BAF93CFF3B7B4AFA0663632C2752AA7AB13C7F8DA83180B92B8EF8CD49F496769CFBE6374E5CA0D1604200C30C2CCAA3C906B2F010400F6F2466D0E11C8E70B74E4F8453A7EF222F185607A6A686C189BCF';
wwv_flow_imp.g_varchar2_table(208) := '2B471BDB48D3CC6F54CD90C87BBB75F5CDA54582BC07DEDCD24FFC196BE963414BEF83678C35D0FC18CFCB8C21D98337EC2D2CB08831597CDDC1DC93979F7BF21E365F98C8E599B5C18F4CA7EAD234C6A58DF894849ECD73F28F1C3F4FA7CE5CA15CDEF8';
wwv_flow_imp.g_varchar2_table(209) := 'F6CA7365F10A025E248000C08B5E83CE1511E03F51FBFEE15374F9CA07861B7F7E0BDBCCCA72339AEAA5EA9AD9CFD4348D78AF970704A1707DA987CE170CCE3D79EF3C1C8952030B66828130891E9A16206E3397138E34D05C79FECACB73393C8DD7A569';
wwv_flow_imp.g_varchar2_table(210) := 'D67011E956DD718D8D8EF0BD1ABA4963B6199171EEFC553A76E202657308028CF032370FA4D94D20607785A80F04EC2490482668EFFEE374E3D6A8A16A03C17069B15F5D7DCC507E2F65E28DA016907FE58B56FD829E83A0F8864431360A12307887C0D5';
wwv_flow_imp.g_varchar2_table(211) := '6BB7892F104D49B64D263C40400102F2AB810206C204BF1228D2DD7BE3F4D63B470CAFF2E6BDDE66367CEEF4623FEB3CC67BEDFC29AEA148668E4D08EA91AB202854DB61EED3189BD60886EA0C09BA776F8276ED3D4623A3F70CE547A6DA094082FD0410';
wwv_flow_imp.g_varchar2_table(212) := '00D8CF1C355A4CA0C07AB1573FB8457B0F1CA3747AE9B6BEE5DA9F70A49178031160230016AB07F136C418E520F3F50ACD6C24804F93944B5F7C6C6A2A4E07DE3F45E72F5D27EC1CB8980E3EAB400001800A5E54D586629134F6CFA879C56281C6C6C669';
wwv_flow_imp.g_varchar2_table(213) := 'D79EA374E8C839E23F6E53AE6C71D1C1FA682B6BFC7B171DC5471509685A8062CDBDC4033E23F66532393A71F242E92E017E6EF173CC48399E87E72DB27398BFC7538F00D29D208000C009EAA8D310815C7E71535DBE181FB61E9F98A48387CFD25BBB0E';
wwv_flow_imp.g_varchar2_table(214) := 'D3BDFB13E5339639CA37D6E12BDACB24E190A204B44090622DBDC4EFF2E001811133F9C6513CB0E4770A4C4E4DB322FAE7662697A37C5EFF370734260DFF41C0090208009CA08E3A0D1128B01EFDED3B6334194FD3347B4EC63334C55EC727E27467F43E';
wwv_flow_imp.g_varchar2_table(215) := '5DB97A834E9E3E4FEF1D3C5EEAA15DBF316C482ECF1408845823D057DA58877FC6D37F04F81D0F4DCD3DA4B1510123D6E758637EE5EA2D76AE1DA5BDFB8FD2E93317E81A9B6A1A1EB94FE393098A2766CECF4432C3469F7274FDC63D8AC7F57F36593F94';
wwv_flow_imp.g_varchar2_table(216) := '30A29DB7F3407B6708049CA916B5828001026CF8F4E0E1D3F4CEBB87E927BB8FD0AEDD87E9ED5D47E8ED770FB18BF0713A7CEC3C9DBB70836EDCBA47A974D680C0992C7C4118BFF08723D19903F8EB5B02FC1C88B5F4D1D2C581E27E396FE079607AE6FC';
wwv_flow_imp.g_varchar2_table(217) := '757AFFC859160C1CA7B777BDCF469F0ED13BEC3C7D8B8D42FDE08DF7E8D4E90B2C10307E5EFAD60930DC310208001C438F8A8D1028160A944927299D4A949ED94C820AF91C15D9E88091F28BF3F005604D6CF897BF2E4EC3677F12E0E7020F087960F890';
wwv_flow_imp.g_varchar2_table(218) := '80F17E393F17F93939FF3CCD6452559FA30F75F0CB3BD8E9140104004E9147BDB612E0C3BC7CCE37D6D24F7CF8BF96CAC57DC35AA4A2AC9304F81D02B1D601AA8FF29D1F7159243C7C410067BA2FDCEC4E234B9BC9B1617EABB50B0623D4C47AFD7CCE57';
wwv_flow_imp.g_varchar2_table(219) := 'D36A6FBEE7F70D6B9746B63D744DD7CD609BAA8E54A4691A451BDB89FFC6412018B65C071E94F2A7E515B9BC02A8E71C010400CEB147CD5613601774DEA36B6E5B467C1B5B2BAA9B1F0C5821DF5C99F270858F8C04345C12F8CE812D7C34A0A185889D43';
wwv_flow_imp.g_varchar2_table(220) := '64D123C80253F0B6082EC41A221030940B9940C012021A05421132FBC11B323EDCDFD6B1B2D4A3D33479C36776FD6E96170888BFF221E68B80C1ED72DD6CA319BA698120F1DF83686D5F41FC0792F86733E4CE971164ACB54068FE211FBE87C94E12105F';
wwv_flow_imp.g_varchar2_table(221) := '0D9CD40A75FB864024D2C83A59269C86AC910F06236C0EB775DE707FC0371C8D1ACA7BB7E5F26AACE7CF1B3A22044B34EF11600D74635327F1CD83F8AF1FF2CFC4CEB57959AA7E1BA98F3151E05D354014AC9900AE90352384805A08F05F9AE33F2FCB2F';
wwv_flow_imp.g_varchar2_table(222) := '86013EEFCA2FAE3A4F8D355601D67BE27BF7F3468BCFD9B6B42DA796F6E5ACC7DF41A190B1FDDE6BD1DBDEB2E64D34F00080AF78E73F76C457BF0718F3D2B1965E05B999E725CE8A9F67AD1D2B889F6B8D4D5D5457DF4CA1700305D8B9C8CF49D258632E';
wwv_flow_imp.g_varchar2_table(223) := '796A5A8002B3BCF9AD87564D4B9967B5F5925083B304100038CB1FB533023C08688A75131F6E6DEF5C457ACFB6CE21967790622DFDD4C87A67FC421C641756264AD1FFAC6131D132DEE0F3A0AB99CD7373E63C2040636414B0464176AED53534130F089A';
wwv_flow_imp.g_varchar2_table(224) := '5BFB4BE7223F278D9DB72BA8C43B823D28080FC709200070DC05500004400004FC4800363B4D000180D31E40FD20000220000220E0000104000E40479520000220E07702B0DF790208009CF701340001100001100001DB092000B01D392A0401100001BF';
wwv_flow_imp.g_varchar2_table(225) := '1380FD6E208000C00D5E800E2000022000022060330104003603477520000220E07702B0DF1D041000B8C30FD002044000044000046C258000C056DCA80C04400004FC4E00F6BB85000200B778027A80000880000880808D041000D8085BFDAACCDBB35E';
wwv_flow_imp.g_varchar2_table(226) := '7D56B01004FC490056BB87000200F7F842014DCCDDB35E01203001044000045C4B0001806B5D03C5400004404035023AF694E9439439A42304C946092000304A0AF940000440C02801B45A46492DCC576616B1CCA18565F0A96A020800AA468782200002';
wwv_flow_imp.g_varchar2_table(227) := '2020208056AB2C181C7417010400EEF207B45191007A832A7AD55C9B708E98CB13D20C1140006008133281400D04D01BAC019E4F8AFAE21CF1892F3D642602000F390BAA82000880000880805904100098451272400004400004840490E03E020800DCE7';
wwv_flow_imp.g_varchar2_table(228) := '13680402200002200002961340006039625400022000027E2700FBDD480001801BBD029D40000440000440C0620208002C060CF120000220E07702B0DF9D041000B8D32F1ED40AF73179D06950190440C0C7041000F8D8F9E69A8E9D4CCCE5096920A00A';
wwv_flow_imp.g_varchar2_table(229) := '01D8E156020800DCEA19E805022000022000021612400060215C880601100001BF1380FD4E11D09F964500E0946F50AF0F09E87F217D0805268380FB082831A3A96F040200F79D7AD0485902FA5F48654D87613E25E051B37D12AB2300F0E8F909B54100';
wwv_flow_imp.g_varchar2_table(230) := '0440000440A0160208006AA187B22000022000024202487037010400EEF60FB4030110F008014CF078C45150F3010104000F50E00D08800008544FC027D3C615004256B7134000E0760F413F10000110000110982560E64813028059A878010110000110';
wwv_flow_imp.g_varchar2_table(231) := '308F00245943C0CC91260400D6F808524100044000047C4CC0CC9EBA551811005845167241000440C0B70460B8993D75AB68DA1F0078212CB28A36E482C07C02AA7F1754B76FBE2FF11E043C48C0FE00C00B6191071D09953D4840F5EF82EAF679F094B3';
wwv_flow_imp.g_varchar2_table(232) := '4B65D4E30D02F60700DEE0022D6B2680AB7FCD08AB15809E77B5E4500E047C45000180AFDC6DA7B16885ECA4BDA02EC45E0B70E083DD04509F57082000F08AA7A0270880000880000898480001808930210A04400004FC4E00F67B870002009B7C850171';
wwv_flow_imp.g_varchar2_table(233) := '9B40A31A1000011000014304100018C2547B264CCBD6CE1012400004DC4E00FA79890002002F790BBA2A4D00A3444ABB17C68180EB082000709D4BA0905F096094C8AF9E57C76E58E22D020800BCE52F680B02200002200002A6104000600A4608010110';
wwv_flow_imp.g_varchar2_table(234) := '0001BF1380FD5E238000C06B1E83BE2000022000022060020104002640840810000110F03B01D8EF3D02D5070058B2EC3D6F43631000011000019713B06F3970F501807D3ABADC5950AF1C01C487E5A8E01808A84A00769947C0BEAB67F5018079D64292';
wwv_flow_imp.g_varchar2_table(235) := '8204101F7AC8A9F65D6F3C0405AA8280FA041000A8EF6358E804012F35AA88D69C384394AA13C678930002006FFA0D5ABB9D001A55B77B08FA8180EF092000F0FD29000020000220500B0194F52A0104005EF51CF4368F809786EBCDB3BA6649C0563342';
wwv_flow_imp.g_varchar2_table(236) := '0800014709200070143F2A7705010CD757E50660AB0A9B7285609077092000F0AEEFA03908800008800008544D000140D5E8501004400004FC4E00F67B990002002F7B0FBA83000880000880409504100054090EC540000440C0EF0460BFB7092000F0B6';
wwv_flow_imp.g_varchar2_table(237) := 'FFA03D08284100771428E14618E1310208003CE630A80B022A12C01D055EF42A74F63A0104005EF720F407011000011000812A082000A8021A8A8000088080DF09C07EEF134000E07D1FC20210000110000110A898801A0100561055EC78140001100081';
wwv_flow_imp.g_varchar2_table(238) := 'EA09A0A40A04D40800B08248857311368000088080370978B413AA4600E0CD53065A574C00915EC5C85000042C2000918B0878F4D2840060911FF1D1CD040461B6E0B09B2D816E20000220E0340104004E7B00F5D74EC0A3D177ED8643020838410075AA';
wwv_flow_imp.g_varchar2_table(239) := '420001802A9E841D20000220000220500101040015C0425610000110F03B01D8AF0E010400EAF812968000088000088080610208000CA3424610000110F03B01D8AF120104002A7913B68000088000088080410208000C82423610000110F03B01D8AF16';
wwv_flow_imp.g_varchar2_table(240) := '0104006AF953496B709BBF926EADCE289C0CD5714329102843000140192838E42E02B8CDBF727F28DB4EE264A8FC6430AD0404A9460001806A1E853DEA12A8A055473BA9EE6900CB40C02C02D50700155C8CCC5216729C2500973BCB9FD0AA3BEC007F57';
wwv_flow_imp.g_varchar2_table(241) := '0FEBD523507D00E0C78B91A75BC0DA1D56BB04F5BE40B0C807043CFDBDF7817F8C98081F96A5547D0050569CE2073DDD02E21BA0F8D909F3AC22E0E9EFBD59503C2E073E2CEB40040065B1E02008800008800008A84D000180DAFE857520000220503301';
wwv_flow_imp.g_varchar2_table(242) := '08509300020035FD0AAB40000440000440404A000180140F1241000440C0EF0460BFAA041000A8EA59D8050220602A012CA335152784B9800002001738C14915705173923EEAF61201BF2E24F7928FA06B6504100054C64BB9DCB8A829E7521804022000';
wwv_flow_imp.g_varchar2_table(243) := '02860820003084099940000440C08F0460B3CA041000A8EC5DD80602200002200002020208000460701804400004FC4E00F6AB4D000180DAFE8575200002200002205096000280B258701004400004FC4E00F6AB4E000180EA1E867D2000022000022050';
wwv_flow_imp.g_varchar2_table(244) := '860002803250700804400004FC4E00F6AB4F000180FA3E868520000220000220B0840002802548700004400004FC4E00F6FB810002003F78193682000880000880C0220208001601C14710000110F03B01D8EF0F020800CCF6337E5DC76CA29007022000';
wwv_flow_imp.g_varchar2_table(245) := '022060010104006643C5AFEB984D14F240A03A0208C6ABE34628E617020800FCE2698FD8896BB6471CE50535118C7BC14BD0D1410208001C848FAA9712C0357B29131C01013B09A02EFF104000E01F5FC3521000011000011078400001C0031478030220';
wwv_flow_imp.g_varchar2_table(246) := '00027E2700FBFD440001809FBC0D5B4100044000044060960002805910780101100001BF1380FDFE228000C05FFE86B52000022000022050228000A084017F40000440C0EF0460BFDF082000F09BC7612F08800008800008300208001804FC0701100001';
wwv_flow_imp.g_varchar2_table(247) := 'BF1380FDFE238000C07F3E87C5200002200002204008007012800008284D00DB4B1B712FF2F8910002003F7A1D3683808F08607B691F391BA6564400014045B8901904400004D423008BFC4900232F33230000009F4944415401803FFD0EAB4100044000';
wwv_flow_imp.g_varchar2_table(248) := '047C4E000180CF4F00980F0220E07702B0DFAF041000F8D5F3B01B0440000440C0D7041000F8DAFD301E0440A012022ADE515089FDC8AB160104006AF913D68000085848007714580817A26D275041008053DF76EFA04210000110B094805B85A3BDB1C3';
wwv_flow_imp.g_varchar2_table(249) := '3315040018FCB2C321A803044000044000ED8D1DE7400501801DEAA00E100001100001BB08A01E7F13F8EF000000FFFF45649B2100000006494441540300E34BB7A5035F88810000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7884190157612941501)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7884191465370941502)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_conductor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7883151057560350749)
,p_name=>'ES_CONDUCTOR'
,p_static_id=>'es-conductor'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1',
    'from   app_usuario',
    'where  username = upper(:APP_USER)',
    'and    rol = ''CONDUCTOR''')))).to_clob
,p_error_message=>unistr('Solo los conductores pueden acceder a esta p\00E1gina.')
,p_version_scn=>'SH256:wWUojyjUblaC1-jPU9gv9_o5rqEPscme1dWqvvJSPF0'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261026040229Z')
,p_updated_on=>wwv_flow_imp.dz('20261026040229Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_pasajero
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7883156033642353053)
,p_name=>'ES_PASAJERO'
,p_static_id=>'es-pasajero'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1',
    'from   app_usuario',
    'where  username = upper(:APP_USER)',
    'and    rol = ''PASAJERO''')))).to_clob
,p_error_message=>unistr('Solo los pasajeros pueden acceder a esta p\00E1gina.')
,p_version_scn=>'SH256:o2DkbprRUeJEaK_3ytTjWabBXDA9a-2ez-N5j_zvC34'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261026040252Z')
,p_updated_on=>wwv_flow_imp.dz('20261026040252Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_processes/wa_api
begin
wwv_flow_imp_shared.create_flow_process(
 p_id=>wwv_flow_imp.id(7319202612010001)
,p_process_sequence=>1
,p_process_point=>'ON_DEMAND'
,p_process_name=>'WA_API'
,p_static_id=>'wa-api'
,p_process_sql_clob=>'wa_pkg.api;'
,p_process_clob_language=>'PLSQL'
,p_security_scheme=>'MUST_NOT_BE_PUBLIC_USER'
);
end;
/
prompt --application/shared_components/logic/application_processes/wa_datos
begin
wwv_flow_imp_shared.create_flow_process(
 p_id=>wwv_flow_imp.id(7319202612010002)
,p_process_sequence=>1
,p_process_point=>'ON_DEMAND'
,p_process_name=>'WA_DATOS'
,p_static_id=>'wa-datos'
,p_process_sql_clob=>'wa_pkg.datos;'
,p_process_clob_language=>'PLSQL'
,p_security_scheme=>'MUST_NOT_BE_PUBLIC_USER'
);
end;
/
prompt --application/shared_components/logic/application_items/g_documento
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(7885212057664960077)
,p_name=>'G_DOCUMENTO'
,p_protection_level=>'I'
,p_version_scn=>'SH256:kFHyZ_8fsUEXqP_6gTFruPXdNH16g00BZTsjhA-sOOg'
,p_created_on=>wwv_flow_imp.dz('20261026040116Z')
,p_updated_on=>wwv_flow_imp.dz('20261026040116Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/logic/application_items/g_rol
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(7883112366706345107)
,p_name=>'G_ROL'
,p_protection_level=>'I'
,p_version_scn=>'SH256:cRlOCDGxXMZiLNdDnY1Grm5WbZb8w5B3mJjJshq24sU'
,p_created_on=>wwv_flow_imp.dz('20261026040133Z')
,p_updated_on=>wwv_flow_imp.dz('20261026040133Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7884199971564941547)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(7884199971564941547)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7884200646345941548)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7884200222911941548)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(7884191727083941503)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(7884186504245941490)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7884186778827941490)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(7884187421692941492)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(7884185886527941488)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(7884186109668941489)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/shared_components/security/authentications/wheels_login
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(7885146672077954562)
,p_name=>'Wheels Login'
,p_static_id=>'wheels-login'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'fn_login_wheels',
  'enable_legacy_attributes', 'N')).to_clob
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'procedure post_auth is',
'    v_es_conductor number := 0;',
'begin',
'    -- 1. Guarda el documento ingresado en el login',
'    apex_util.set_session_state(''G_DOCUMENTO'', :APP_USER);',
'',
unistr('    -- 2. Verifica si el documento est\00E1 registrado como conductor'),
'    select count(*)',
'    into v_es_conductor',
'    from CONDUCTOR',
'    where documento = :APP_USER;',
'',
'    -- 3. Asigna el rol correspondiente',
'    if v_es_conductor > 0 then',
'        apex_util.set_session_state(''G_ROL'', ''CONDUCTOR'');',
'    else',
'        apex_util.set_session_state(''G_ROL'', ''PASAJERO'');',
'    end if;',
'end post_auth;'))
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:v4EN0wUynjmhsQQ0TzDCds9qYJpEvOhUWYrGsXPfc5Y'
,p_created_on=>wwv_flow_imp.dz('20261026040021Z')
,p_updated_on=>wwv_flow_imp.dz('20261027033130Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'H.PENAGOSC@UNIANDES.EDU.CO'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_last_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Wheels Alpes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_last_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988609288757546058)
,p_plug_name=>'Bienvenido'
,p_static_id=>'bienvenido'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('<p>Sesi\00F3n iniciada como <strong>&APP_USER.</strong>.</p><p>Usa el men\00FA lateral: los conductores ven sus veh\00EDculos, viajes, tablero y consultas; los pasajeros ven sus reservas y su tablero.</p>')
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7884199383879941545)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Buscar viajes'
,p_alias=>'BUSCAR-VIAJES'
,p_step_title=>'Buscar viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988431304591905820)
,p_plug_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('Viajes programados. No necesitas iniciar sesi\00F3n para consultarlos.')
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988431304230789574)
,p_name=>'Viajes disponibles'
,p_static_id=>'viajes-disponibles'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select v.id_viaje,',
'       to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') as salida,',
'       e.nombre || '' '' || e.apellido as conductor,',
'       veh.marca || '' '' || veh.modelo || '' '' || veh.color || '' ('' || veh.placa || '')'' as vehiculo,',
'       v.ruta_general,',
'       (select listagg(p.orden || ''. '' || p.ubicacion_parada || '' ('' || pp.localidad || '')'', ''<br>'')',
'                 within group (order by p.orden)',
'          from parada p',
'          join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'         where p.id_viaje = v.id_viaje) as puntos_recogida,',
'       v.costo,',
'       v.cupos_del_viaje - (select count(*) from solicitud s',
'                             where s.id_viaje = v.id_viaje',
'                               and s.estado_solicitud = ''aceptada'') as cupos_disponibles,',
'       ''<a href="'' || apex_page.get_url(p_page => 41, p_items => ''P41_VIAJE'', p_values => v.id_viaje)',
'         || ''">Solicitar cupo</a>'' as solicitar',
'  from viaje v',
'  join vehiculo veh on veh.placa = v.placa',
'  join estudiante e on e.documento = veh.documento',
' where v.estado = ''programado''',
'   and v.fecha_hora_salida > systimestamp',
'   and (:P10_FECHA is null or trunc(v.fecha_hora_salida) = to_date(:P10_FECHA, ''YYYY-MM-DD''))',
'   and (:P10_LOCALIDAD is null or exists (',
'          select 1',
'            from parada p',
'            join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'           where p.id_viaje = v.id_viaje',
'             and pp.localidad = :P10_LOCALIDAD))',
' order by v.fecha_hora_salida'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay viajes programados con esos filtros.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304483146049)
,p_query_column_id=>3
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304512778018)
,p_query_column_id=>7
,p_column_alias=>'COSTO'
,p_column_display_sequence=>70
,p_column_heading=>'Costo'
,p_column_format=>'FML999G999'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304868367064)
,p_query_column_id=>8
,p_column_alias=>'CUPOS_DISPONIBLES'
,p_column_display_sequence=>80
,p_column_heading=>'Cupos disp.'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304307037025)
,p_query_column_id=>1
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>10
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304762572753)
,p_query_column_id=>6
,p_column_alias=>'PUNTOS_RECOGIDA'
,p_column_display_sequence=>60
,p_column_heading=>'Puntos de recogida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304243060591)
,p_query_column_id=>5
,p_column_alias=>'RUTA_GENERAL'
,p_column_display_sequence=>50
,p_column_heading=>'Ruta general'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304537467125)
,p_query_column_id=>2
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304650316911)
,p_query_column_id=>9
,p_column_alias=>'SOLICITAR'
,p_column_display_sequence=>90
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988431304912261731)
,p_query_column_id=>4
,p_column_alias=>'VEHICULO'
,p_column_display_sequence=>40
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988431304917433870)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988431304591905820)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Buscar'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431304670371365)
,p_name=>'P10_FECHA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988431304591905820)
,p_prompt=>'Fecha de salida'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431304697027794)
,p_name=>'P10_LOCALIDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988431304591905820)
,p_prompt=>'Zona de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select localidad d, localidad r from localidad order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Crear cuenta'
,p_alias=>'CREAR-CUENTA'
,p_step_title=>'Crear cuenta'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988431312682023964)
,p_plug_name=>unistr('Informaci\00F3n personal')
,p_static_id=>unistr('informaci\00F3n-personal')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('Tu usuario para iniciar sesi\00F3n ser\00E1 tu correo institucional.')
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988431312673224469)
,p_plug_name=>unistr('Veh\00EDculo (solo conductores)')
,p_static_id=>unistr('veh\00EDculo-solo-conductores')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>'Obligatorio si la cuenta es de conductor.'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988431312558374865)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_button_name=>'REGISTRAR'
,p_static_id=>'registrar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear cuenta'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312397872875)
,p_name=>'P20_ANIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312707612029)
,p_name=>'P20_APELLIDO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Apellidos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312048469007)
,p_name=>'P20_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>unistr('N\00FAmero de celular')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>10
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312533473136)
,p_name=>'P20_COLOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>'Color'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312014238516)
,p_name=>'P20_CONTRASENA'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>unistr('Contrase\00F1a')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_cMaxlength=>100
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312608601959)
,p_name=>'P20_CORREO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Correo institucional'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312678327598)
,p_name=>'P20_CUPOS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>unistr('N\00FAmero de cupos')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312416584984)
,p_name=>'P20_DOCUMENTO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Documento de identidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>15
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312290409912)
,p_name=>'P20_MARCA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>'Marca'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312862797737)
,p_name=>'P20_MODELO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>'Modelo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312241907096)
,p_name=>'P20_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Nombre'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312463748086)
,p_name=>'P20_PLACA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988431312673224469)
,p_prompt=>'Placa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>7
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312641004668)
,p_name=>'P20_PROGRAMA'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Programa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nombre_programa d, nombre_programa r from programa where nombre_universidad = :P20_UNIVERSIDAD order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_lov_cascade_parent_items=>'P20_UNIVERSIDAD'
,p_ajax_items_to_submit=>'P20_UNIVERSIDAD'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312085532654)
,p_name=>'P20_TIPO'
,p_is_required=>true
,p_item_sequence=>5
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Tipo de cuenta'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:Conductor;CONDUCTOR,Pasajero;PASAJERO'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988431312278750151)
,p_name=>'P20_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988431312682023964)
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nombre_universidad d, nombre_universidad r from universidad order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988431312164117242)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar cuenta'
,p_static_id=>'registrar-cuenta'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_dominio universidad.dominio_correo%type;',
'begin',
'    -- El correo debe pertenecer al dominio de la universidad seleccionada',
'    select dominio_correo into v_dominio',
'      from universidad',
'     where nombre_universidad = :P20_UNIVERSIDAD;',
'    if lower(:P20_CORREO) not like ''%@'' || lower(v_dominio) then',
'        raise_application_error(-20001, ''El correo debe pertenecer al dominio @'' || v_dominio);',
'    end if;',
'',
'    insert into estudiante (documento, nombre, apellido, correo_institucional, numero_celular, nombre_universidad, nombre_programa)',
'    values (:P20_DOCUMENTO, :P20_NOMBRE, :P20_APELLIDO, lower(:P20_CORREO), :P20_CELULAR, :P20_UNIVERSIDAD, :P20_PROGRAMA);',
'',
'    -- Un conductor solo se puede registrar si inscribe un vehiculo',
'    if :P20_TIPO = ''CONDUCTOR'' then',
'        if :P20_PLACA is null or :P20_MARCA is null or :P20_MODELO is null',
'           or :P20_ANIO is null or :P20_COLOR is null or :P20_CUPOS is null then',
unistr('            raise_application_error(-20002, ''Para registrarte como conductor debes inscribir un veh\00EDculo.'');'),
'        end if;',
'        insert into conductor (documento) values (:P20_DOCUMENTO);',
'        insert into vehiculo (placa, marca, modelo, anio, color, numero_cupos, documento)',
'        values (upper(:P20_PLACA), :P20_MARCA, :P20_MODELO, :P20_ANIO, :P20_COLOR, :P20_CUPOS, :P20_DOCUMENTO);',
'    end if;',
'',
'    insert into app_usuario (username, contrasena, rol, documento)',
'    values (upper(:P20_CORREO), :P20_CONTRASENA, :P20_TIPO, :P20_DOCUMENTO);',
'',
'    apex_util.clear_page_cache(20);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988431312558374865)
,p_process_success_message=>unistr('Cuenta creada. Ya puedes iniciar sesi\00F3n con tu correo institucional.')
,p_internal_uid=>6988431312170579529
);
end;
/
prompt --application/pages/page_00030
begin
wwv_flow_imp_page.create_page(
 p_id=>30
,p_name=>unistr('Mis veh\00EDculos')
,p_alias=>'MIS-VEHICULOS'
,p_step_title=>unistr('Mis veh\00EDculos')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988462117060907036)
,p_name=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select placa, marca, modelo, anio, color, numero_cupos',
'  from vehiculo',
' where documento = (select documento from app_usuario where username = upper(:APP_USER))',
' order by placa'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117052105255)
,p_query_column_id=>4
,p_column_alias=>'ANIO'
,p_column_display_sequence=>40
,p_column_heading=>unistr('A\00F1o')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117263227959)
,p_query_column_id=>5
,p_column_alias=>'COLOR'
,p_column_display_sequence=>50
,p_column_heading=>'Color'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117687559508)
,p_query_column_id=>2
,p_column_alias=>'MARCA'
,p_column_display_sequence=>20
,p_column_heading=>'Marca'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117804431686)
,p_query_column_id=>3
,p_column_alias=>'MODELO'
,p_column_display_sequence=>30
,p_column_heading=>'Modelo'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117771747971)
,p_query_column_id=>6
,p_column_alias=>'NUMERO_CUPOS'
,p_column_display_sequence=>60
,p_column_heading=>'Cupos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988462117822385661)
,p_query_column_id=>1
,p_column_alias=>'PLACA'
,p_column_display_sequence=>10
,p_column_heading=>'Placa'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988462117105178468)
,p_plug_name=>unistr('Registrar veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988462117234539276)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_button_name=>'REGISTRAR'
,p_static_id=>'registrar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Registrar veh\00EDculo')
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117261914333)
,p_name=>'P30_ANIO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117103907008)
,p_name=>'P30_COLOR'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>'Color'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117042587449)
,p_name=>'P30_CUPOS'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>unistr('N\00FAmero de cupos')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117590666965)
,p_name=>'P30_MARCA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>'Marca'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117471471093)
,p_name=>'P30_MODELO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>'Modelo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117906109680)
,p_name=>'P30_PLACA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988462117105178468)
,p_prompt=>'Placa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>7
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988462117742294224)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Registrar veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    insert into vehiculo (placa, marca, modelo, anio, color, numero_cupos, documento)',
'    values (upper(:P30_PLACA), :P30_MARCA, :P30_MODELO, :P30_ANIO, :P30_COLOR, :P30_CUPOS, (select documento from app_usuario where username = upper(:APP_USER)));',
'    apex_util.clear_page_cache(30);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988462117234539276)
,p_process_success_message=>unistr('Veh\00EDculo registrado.')
,p_internal_uid=>6988462117278412277
);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Publicar viaje'
,p_alias=>'PUBLICAR-VIAJE'
,p_step_title=>'Publicar viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988462117417743097)
,p_plug_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('El origen es la parada 1 y el destino la \00FAltima. Las paradas intermedias son opcionales.')
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988462117353068024)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_button_name=>'PUBLICAR'
,p_static_id=>'publicar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Publicar viaje'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117269699027)
,p_name=>'P31_COSTO'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Tarifa por pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117285986444)
,p_name=>'P31_CUPOS'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Cupos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117548464228)
,p_name=>'P31_DESTINO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Destino'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select ubicacion_parada || '' ('' || localidad || '')'' d, ubicacion_parada r from punto_parada order by localidad, ubicacion_parada'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117412592005)
,p_name=>'P31_DISTANCIA'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Distancia (km)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117536431266)
,p_name=>'P31_DURACION'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>unistr('Duraci\00F3n (min)')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117052765774)
,p_name=>'P31_ORIGEN'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Punto de origen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select ubicacion_parada || '' ('' || localidad || '')'' d, ubicacion_parada r from punto_parada order by localidad, ubicacion_parada'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117896574975)
,p_name=>'P31_PARADA2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Parada intermedia 1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select ubicacion_parada || '' ('' || localidad || '')'' d, ubicacion_parada r from punto_parada order by localidad, ubicacion_parada'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Ninguna -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117491714082)
,p_name=>'P31_PARADA3'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Parada intermedia 2'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select ubicacion_parada || '' ('' || localidad || '')'' d, ubicacion_parada r from punto_parada order by localidad, ubicacion_parada'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Ninguna -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117530244195)
,p_name=>'P31_PLACA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>unistr('Veh\00EDculo')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select placa || '' - '' || marca || '' '' || modelo d, placa r from vehiculo where documento = (select documento from app_usuario where username = upper(:APP_USER)) order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117244970829)
,p_name=>'P31_RUTA'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Ruta general'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>150
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988462117429253856)
,p_name=>'P31_SALIDA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988462117417743097)
,p_prompt=>'Fecha y hora de salida'
,p_format_mask=>'YYYY-MM-DD HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988462117582099232)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    type t_paradas is table of punto_parada.ubicacion_parada%type;',
'    v_paradas  t_paradas := t_paradas(:P31_ORIGEN);',
'    v_salida   timestamp := to_timestamp(:P31_SALIDA, ''YYYY-MM-DD HH24:MI'');',
'    v_max      vehiculo.numero_cupos%type;',
'    v_id       viaje.id_viaje%type;',
'    v_n        pls_integer;',
'begin',
'    -- El vehiculo debe ser del conductor autenticado',
'    select numero_cupos into v_max',
'      from vehiculo',
'     where placa = :P31_PLACA',
'       and documento = (select documento from app_usuario where username = upper(:APP_USER));',
'',
'    if v_salida <= systimestamp then',
'        raise_application_error(-20001, ''La fecha de salida debe ser futura.'');',
'    end if;',
'    if :P31_CUPOS < 1 or :P31_CUPOS > v_max then',
unistr('        raise_application_error(-20002, ''Los cupos del viaje deben estar entre 1 y '' || v_max || '' (cupos del veh\00EDculo).'');'),
'    end if;',
'',
'    -- Paradas: origen (orden 1), intermedias opcionales y destino (ultima)',
'    if :P31_PARADA2 is not null then v_paradas.extend; v_paradas(v_paradas.count) := :P31_PARADA2; end if;',
'    if :P31_PARADA3 is not null then v_paradas.extend; v_paradas(v_paradas.count) := :P31_PARADA3; end if;',
'    v_paradas.extend; v_paradas(v_paradas.count) := :P31_DESTINO;',
'    v_n := v_paradas.count;',
'',
'    insert into viaje (fecha_hora_salida, punto_origen, ruta_general, cupos_del_viaje, costo, estado, distancia, duracion, placa)',
'    values (v_salida, :P31_ORIGEN, :P31_RUTA, :P31_CUPOS, :P31_COSTO, ''programado'', :P31_DISTANCIA, :P31_DURACION, :P31_PLACA)',
'    returning id_viaje into v_id;',
'',
'    -- Hora y km de cada parada se reparten proporcionalmente en el recorrido',
'    for i in 1 .. v_n loop',
'        insert into parada (id_viaje, orden, ubicacion_parada, hora, km_acumulados)',
'        values (v_id, i, v_paradas(i),',
'                v_salida + numtodsinterval(:P31_DURACION * (i - 1) / (v_n - 1), ''MINUTE''),',
'                round(:P31_DISTANCIA * (i - 1) / (v_n - 1), 2));',
'    end loop;',
'',
'    apex_util.clear_page_cache(31);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988462117353068024)
,p_process_success_message=>'Viaje publicado.'
,p_internal_uid=>6988462117660013766
);
end;
/
prompt --application/pages/page_00032
begin
wwv_flow_imp_page.create_page(
 p_id=>32
,p_name=>'Gestionar mis viajes'
,p_alias=>'GESTIONAR-VIAJES'
,p_step_title=>'Gestionar mis viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988501755156345735)
,p_plug_name=>'Actualizar estado del viaje'
,p_static_id=>'actualizar-estado-del-viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('Secuencia v\00E1lida: programado \2192 en curso \2192 completado. Se puede cancelar con al menos 2 horas de anticipaci\00F3n.')
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988501755901430067)
,p_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select v.id_viaje,',
'       to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') as salida,',
'       v.placa,',
'       v.ruta_general,',
'       v.estado,',
'       v.cupos_del_viaje,',
'       v.costo,',
'       (select listagg(e.nombre || '' '' || e.apellido, '', '') within group (order by e.apellido)',
'          from solicitud s',
'          join estudiante e on e.documento = s.documento',
'         where s.id_viaje = v.id_viaje',
'           and s.estado_solicitud = ''aceptada'') as pasajeros_confirmados,',
'       (select count(*) from solicitud s',
'         where s.id_viaje = v.id_viaje',
'           and s.estado_solicitud = ''pendiente'') as pendientes',
'  from viaje v',
' where v.id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)))',
' order by v.fecha_hora_salida desc'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756069071845)
,p_query_column_id=>7
,p_column_alias=>'COSTO'
,p_column_display_sequence=>70
,p_column_heading=>'Costo'
,p_column_format=>'FML999G999'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756511870943)
,p_query_column_id=>6
,p_column_alias=>'CUPOS_DEL_VIAJE'
,p_column_display_sequence=>60
,p_column_heading=>'Cupos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756614505512)
,p_query_column_id=>5
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>50
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756567638211)
,p_query_column_id=>1
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>10
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756758415686)
,p_query_column_id=>8
,p_column_alias=>'PASAJEROS_CONFIRMADOS'
,p_column_display_sequence=>80
,p_column_heading=>'Pasajeros confirmados'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756069072266)
,p_query_column_id=>9
,p_column_alias=>'PENDIENTES'
,p_column_display_sequence=>90
,p_column_heading=>'Solicitudes pendientes'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756627281567)
,p_query_column_id=>3
,p_column_alias=>'PLACA'
,p_column_display_sequence=>30
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756160324820)
,p_query_column_id=>4
,p_column_alias=>'RUTA_GENERAL'
,p_column_display_sequence=>40
,p_column_heading=>'Ruta'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756640490422)
,p_query_column_id=>2
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988501755309329778)
,p_plug_name=>'Solicitudes pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988501755407574513)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988501755309329778)
,p_button_name=>'ACEPTAR'
,p_static_id=>'aceptar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aceptar'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988501755973894938)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988501755156345735)
,p_button_name=>'ACTUALIZAR'
,p_static_id=>'actualizar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Actualizar estado'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988501755341007784)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(6988501755309329778)
,p_button_name=>'RECHAZAR'
,p_static_id=>'rechazar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Rechazar'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988501756425417003)
,p_name=>'P32_ESTADO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988501755156345735)
,p_prompt=>'Nuevo estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:En curso;en curso,Completado;completado,Cancelado;cancelado'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988501756311538206)
,p_name=>'P32_SOLICITUD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988501755309329778)
,p_prompt=>'Solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''Viaje '' || s.id_viaje || '' - '' || e.nombre || '' '' || e.apellido || '' - recoger en '' || p.ubicacion_parada d,',
'       s.documento || '':'' || s.id_viaje r',
'  from solicitud s',
'  join estudiante e on e.documento = s.documento',
'  join parada p on p.id_viaje = s.id_viaje and p.orden = s.orden',
' where s.estado_solicitud = ''pendiente''',
'   and s.id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)))',
' order by s.id_viaje'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988501756919216838)
,p_name=>'P32_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988501755156345735)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''Viaje '' || v.id_viaje || '' - '' || to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') || '' ('' || v.estado || '')'' d, v.id_viaje r',
'  from viaje v',
' where v.estado in (''programado'', ''en curso'')',
'   and v.id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)))',
' order by v.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988501756928540003)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Aceptar solicitud'
,p_static_id=>'aceptar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_doc   solicitud.documento%type := substr(:P32_SOLICITUD, 1, instr(:P32_SOLICITUD, '':'') - 1);',
'    v_viaje solicitud.id_viaje%type  := to_number(substr(:P32_SOLICITUD, instr(:P32_SOLICITUD, '':'') + 1));',
'    v_estado viaje.estado%type;',
'    v_cupos  viaje.cupos_del_viaje%type;',
'    v_ocup   number;',
'begin',
'    if :P32_SOLICITUD is null then',
'        raise_application_error(-20001, ''Seleccione una solicitud.'');',
'    end if;',
'    select v.estado, v.cupos_del_viaje into v_estado, v_cupos',
'      from viaje v',
'     where v.id_viaje = v_viaje',
'       and v.id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)));',
'    if v_estado <> ''programado'' then',
'        raise_application_error(-20002, ''Solo se aceptan solicitudes de viajes programados.'');',
'    end if;',
'    select count(*) into v_ocup',
'      from solicitud',
'     where id_viaje = v_viaje',
'       and estado_solicitud = ''aceptada'';',
'    if v_ocup >= v_cupos then',
'        raise_application_error(-20003, ''El viaje ya no tiene cupos disponibles.'');',
'    end if;',
'    update solicitud',
'       set estado_solicitud = ''aceptada''',
'     where documento = v_doc',
'       and id_viaje = v_viaje',
'       and estado_solicitud = ''pendiente'';',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988501755407574513)
,p_process_success_message=>'Solicitud aceptada.'
,p_internal_uid=>6988501756509925822
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988501756356009350)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Actualizar estado'
,p_static_id=>'actualizar-estado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_actual viaje.estado%type;',
'    v_salida viaje.fecha_hora_salida%type;',
'begin',
'    select v.estado, v.fecha_hora_salida into v_actual, v_salida',
'      from viaje v',
'     where v.id_viaje = :P32_VIAJE',
'       and v.id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)));',
'',
'    if v_actual in (''completado'', ''cancelado'') then',
'        raise_application_error(-20001, ''No se puede modificar un viaje '' || v_actual || ''.'');',
'    elsif :P32_ESTADO = ''en curso'' and v_actual <> ''programado'' then',
'        raise_application_error(-20002, ''Solo un viaje programado puede pasar a en curso.'');',
'    elsif :P32_ESTADO = ''completado'' and v_actual <> ''en curso'' then',
'        raise_application_error(-20003, ''Solo un viaje en curso puede pasar a completado.'');',
'    elsif :P32_ESTADO = ''cancelado'' and v_salida - systimestamp < interval ''2'' hour then',
unistr('        raise_application_error(-20004, ''Solo se puede cancelar con al menos 2 horas de anticipaci\00F3n.'');'),
'    end if;',
'',
'    update viaje set estado = :P32_ESTADO where id_viaje = :P32_VIAJE;',
'',
'    -- Al cancelar el viaje se cancelan las reservas de los pasajeros',
'    if :P32_ESTADO = ''cancelado'' then',
'        update solicitud',
'           set estado_solicitud = ''cancelada''',
'         where id_viaje = :P32_VIAJE',
'           and estado_solicitud in (''pendiente'', ''aceptada'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988501755973894938)
,p_process_success_message=>'Estado del viaje actualizado.'
,p_internal_uid=>6988501756438571633
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988501756498817045)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Rechazar solicitud'
,p_static_id=>'rechazar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_doc   solicitud.documento%type := substr(:P32_SOLICITUD, 1, instr(:P32_SOLICITUD, '':'') - 1);',
'    v_viaje solicitud.id_viaje%type  := to_number(substr(:P32_SOLICITUD, instr(:P32_SOLICITUD, '':'') + 1));',
'begin',
'    if :P32_SOLICITUD is null then',
'        raise_application_error(-20001, ''Seleccione una solicitud.'');',
'    end if;',
'    update solicitud',
'       set estado_solicitud = ''rechazada''',
'     where documento = v_doc',
'       and id_viaje = v_viaje',
'       and estado_solicitud = ''pendiente''',
'       and id_viaje in (select v.id_viaje from viaje v join vehiculo veh on veh.placa = v.placa where veh.documento = (select documento from app_usuario where username = upper(:APP_USER)));',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988501755341007784)
,p_process_success_message=>'Solicitud rechazada.'
,p_internal_uid=>6988501756192945548
);
end;
/
prompt --application/pages/page_00033
begin
wwv_flow_imp_page.create_page(
 p_id=>33
,p_name=>'Tablero del conductor'
,p_alias=>'TABLERO-CONDUCTOR'
,p_step_title=>'Tablero del conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988501756925558355)
,p_plug_name=>unistr('Ingresos por d\00EDa')
,p_static_id=>unistr('ingresos-por-d\00EDa')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988501756915678579)
,p_region_id=>wwv_flow_imp.id(6988501756925558355)
,p_chart_type=>'bar'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988501756198796845)
,p_chart_id=>wwv_flow_imp.id(6988501756915678579)
,p_static_id=>unistr('ingresos-por-d\00EDa')
,p_seq=>10
,p_name=>unistr('Ingresos por d\00EDa')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select to_char(v.fecha_hora_salida, ''YYYY-MM-DD'') as etiqueta,',
'       sum(v.costo) as valor',
'  from viaje v',
'  join vehiculo veh on veh.placa = v.placa',
'  join solicitud s on s.id_viaje = v.id_viaje and s.estado_solicitud = ''aceptada''',
' where veh.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'   and v.estado = ''completado''',
' group by to_char(v.fecha_hora_salida, ''YYYY-MM-DD'')',
' order by 1'))
,p_series_type=>'bar'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988501756487541018)
,p_chart_id=>wwv_flow_imp.id(6988501756915678579)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988501756471781294)
,p_chart_id=>wwv_flow_imp.id(6988501756915678579)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Ingresos ($)'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988501756202491453)
,p_name=>'Mis indicadores (viajes completados)'
,p_static_id=>'mis-indicadores-viajes-completados'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--dash:t-BadgeList--fluid'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with mv as (',
'    select v.id_viaje, v.costo, v.distancia, v.duracion',
'      from viaje v',
'      join vehiculo veh on veh.placa = v.placa',
'     where veh.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'       and v.estado = ''completado''',
'), pas as (',
'    select s.id_viaje, count(*) as n',
'      from solicitud s',
'     where s.estado_solicitud = ''aceptada''',
'     group by s.id_viaje',
')',
'select (select count(*) from mv) as viajes,',
'       (select nvl(sum(p.n), 0) from mv join pas p on p.id_viaje = mv.id_viaje) as pasajeros,',
'       (select round(nvl(sum(duracion), 0) / 60, 1) from mv) as horas,',
'       (select to_char(nvl(sum(mv.costo * p.n), 0), ''FM$999G999G999'') from mv join pas p on p.id_viaje = mv.id_viaje) as ingresos,',
'       (select nvl(sum(distancia), 0) from mv) as km',
'  from dual'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756264124107)
,p_query_column_id=>3
,p_column_alias=>'HORAS'
,p_column_display_sequence=>30
,p_column_heading=>'Tiempo total (h)'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756190181246)
,p_query_column_id=>4
,p_column_alias=>'INGRESOS'
,p_column_display_sequence=>40
,p_column_heading=>'Ingresos'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756951063417)
,p_query_column_id=>5
,p_column_alias=>'KM'
,p_column_display_sequence=>50
,p_column_heading=>'Distancia total (km)'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756336747431)
,p_query_column_id=>2
,p_column_alias=>'PASAJEROS'
,p_column_display_sequence=>20
,p_column_heading=>'Pasajeros transportados'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988501756970113677)
,p_query_column_id=>1
,p_column_alias=>'VIAJES'
,p_column_display_sequence=>10
,p_column_heading=>'Viajes completados'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988501756531117255)
,p_plug_name=>'Mis viajes por estado'
,p_static_id=>'mis-viajes-por-estado'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988501756653070166)
,p_region_id=>wwv_flow_imp.id(6988501756531117255)
,p_chart_type=>'pie'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988501756641098987)
,p_chart_id=>wwv_flow_imp.id(6988501756653070166)
,p_static_id=>'mis-viajes-por-estado'
,p_seq=>10
,p_name=>'Mis viajes por estado'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select v.estado as etiqueta, count(*) as valor',
'  from viaje v',
'  join vehiculo veh on veh.placa = v.placa',
' where veh.documento = (select documento from app_usuario where username = upper(:APP_USER))',
' group by v.estado'))
,p_series_type=>'pie'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988501756617019906)
,p_chart_id=>wwv_flow_imp.id(6988501756653070166)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988501756145715533)
,p_chart_id=>wwv_flow_imp.id(6988501756653070166)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
end;
/
prompt --application/pages/page_00034
begin
wwv_flow_imp_page.create_page(
 p_id=>34
,p_name=>'Consultas'
,p_alias=>'CONSULTAS'
,p_step_title=>'Consultas'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988529301649149362)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>'El conductor y la localidad solo aplican a RFC3.'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988529301008119219)
,p_plug_name=>'RFC1 - Demanda por localidad'
,p_static_id=>'rfc1-demanda-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988529301593348837)
,p_region_id=>wwv_flow_imp.id(6988529301008119219)
,p_chart_type=>'bar'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988529301512560305)
,p_chart_id=>wwv_flow_imp.id(6988529301593348837)
,p_static_id=>'solicitudes'
,p_seq=>10
,p_name=>'Solicitudes'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- RFC1: solicitudes de cupo por localidad en el periodo',
'select pp.localidad as etiqueta,',
'       count(*) as valor',
'  from solicitud s',
'  join parada p        on p.id_viaje = s.id_viaje and p.orden = s.orden',
'  join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
' where s.fecha_solicitud >= to_date(:P34_DESDE, ''YYYY-MM-DD'') and s.fecha_solicitud < to_date(:P34_HASTA, ''YYYY-MM-DD'') + 1',
' group by pp.localidad',
' order by valor desc'))
,p_ajax_items_to_submit=>'P34_DESDE,P34_HASTA,P34_CONDUCTOR,P34_LOCALIDAD'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301096980609)
,p_chart_id=>wwv_flow_imp.id(6988529301593348837)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301110434227)
,p_chart_id=>wwv_flow_imp.id(6988529301593348837)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Solicitudes'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988529301852267632)
,p_plug_name=>'RFC2 - Ingresos estimados por localidad'
,p_static_id=>'rfc2-ingresos-estimados-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988529301219905851)
,p_region_id=>wwv_flow_imp.id(6988529301852267632)
,p_chart_type=>'bar'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988529301715123017)
,p_chart_id=>wwv_flow_imp.id(6988529301219905851)
,p_static_id=>'ingresos'
,p_seq=>10
,p_name=>'Ingresos'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- RFC2: ingresos estimados (tarifa x pasajero aceptado) por localidad de recogida',
'select pp.localidad as etiqueta,',
'       sum(v.costo) as valor',
'  from solicitud s',
'  join viaje v         on v.id_viaje = s.id_viaje',
'  join parada p        on p.id_viaje = s.id_viaje and p.orden = s.orden',
'  join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
' where s.estado_solicitud = ''aceptada''',
'   and v.estado <> ''cancelado''',
'   and v.fecha_hora_salida >= to_date(:P34_DESDE, ''YYYY-MM-DD'') and v.fecha_hora_salida < to_date(:P34_HASTA, ''YYYY-MM-DD'') + 1',
' group by pp.localidad',
' order by valor desc'))
,p_ajax_items_to_submit=>'P34_DESDE,P34_HASTA,P34_CONDUCTOR,P34_LOCALIDAD'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301507335103)
,p_chart_id=>wwv_flow_imp.id(6988529301219905851)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301111264457)
,p_chart_id=>wwv_flow_imp.id(6988529301219905851)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Ingresos ($)'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988529301227152950)
,p_name=>'RFC3 - Detalle de viajes'
,p_static_id=>'rfc3-detalle-de-viajes'
,p_template=>4075786578761660127
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select e.nombre || '' '' || e.apellido as conductor,',
'       v.id_viaje,',
'       to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') as salida,',
'       v.estado,',
'       v.costo,',
'       (select listagg(distinct pp.localidad, '', '') within group (order by pp.localidad)',
'          from parada p',
'          join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'         where p.id_viaje = v.id_viaje) as localidades',
'  from viaje v',
'  join vehiculo veh  on veh.placa = v.placa',
'  join estudiante e  on e.documento = veh.documento',
' where v.fecha_hora_salida >= to_date(:P34_DESDE, ''YYYY-MM-DD'') and v.fecha_hora_salida < to_date(:P34_HASTA, ''YYYY-MM-DD'') + 1',
'   and (:P34_CONDUCTOR is null or veh.documento = :P34_CONDUCTOR)',
'   and (:P34_LOCALIDAD is null or exists (',
'          select 1',
'            from parada p',
'            join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'           where p.id_viaje = v.id_viaje',
'             and pp.localidad = :P34_LOCALIDAD))',
' order by v.fecha_hora_salida desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P34_DESDE,P34_HASTA,P34_CONDUCTOR,P34_LOCALIDAD'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301930282451)
,p_query_column_id=>1
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>10
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301810689652)
,p_query_column_id=>5
,p_column_alias=>'COSTO'
,p_column_display_sequence=>50
,p_column_heading=>'Costo'
,p_column_format=>'FML999G999'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301412312810)
,p_query_column_id=>4
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>40
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301757508794)
,p_query_column_id=>2
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>20
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301850435983)
,p_query_column_id=>6
,p_column_alias=>'LOCALIDADES'
,p_column_display_sequence=>60
,p_column_heading=>'Localidades'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988529301462574978)
,p_query_column_id=>3
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>30
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988529301171018136)
,p_plug_name=>unistr('RFC3 - Viajes por conductor a trav\00E9s del tiempo')
,p_static_id=>unistr('rfc3-viajes-por-conductor-a-trav\00E9s-del-tiempo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988529301985759120)
,p_region_id=>wwv_flow_imp.id(6988529301171018136)
,p_chart_type=>'line'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988529301920912732)
,p_chart_id=>wwv_flow_imp.id(6988529301985759120)
,p_static_id=>unistr('rfc3-viajes-por-conductor-a-trav\00E9s-del-tiempo')
,p_seq=>10
,p_name=>unistr('RFC3 - Viajes por conductor a trav\00E9s del tiempo')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- RFC3: viajes por conductor a traves del tiempo',
'select to_char(v.fecha_hora_salida, ''YYYY-MM-DD'') as etiqueta,',
'       e.nombre || '' '' || e.apellido as serie,',
'       count(*) as valor',
'  from viaje v',
'  join vehiculo veh  on veh.placa = v.placa',
'  join estudiante e  on e.documento = veh.documento',
' where v.fecha_hora_salida >= to_date(:P34_DESDE, ''YYYY-MM-DD'') and v.fecha_hora_salida < to_date(:P34_HASTA, ''YYYY-MM-DD'') + 1',
'   and (:P34_CONDUCTOR is null or veh.documento = :P34_CONDUCTOR)',
'   and (:P34_LOCALIDAD is null or exists (',
'          select 1',
'            from parada p',
'            join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'           where p.id_viaje = v.id_viaje',
'             and pp.localidad = :P34_LOCALIDAD))',
' group by to_char(v.fecha_hora_salida, ''YYYY-MM-DD''), e.nombre || '' '' || e.apellido',
' order by 1'))
,p_ajax_items_to_submit=>'P34_DESDE,P34_HASTA,P34_CONDUCTOR,P34_LOCALIDAD'
,p_series_type=>'line'
,p_series_name_column_name=>'SERIE'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301150537282)
,p_chart_id=>wwv_flow_imp.id(6988529301985759120)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988529301128109711)
,p_chart_id=>wwv_flow_imp.id(6988529301985759120)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Viajes'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988529301996720873)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988529301649149362)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988529301078206052)
,p_name=>'P34_CONDUCTOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988529301649149362)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select e.nombre || '' '' || e.apellido d, c.documento r from conductor c join estudiante e on e.documento = c.documento order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todos -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988529301808056901)
,p_name=>'P34_DESDE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988529301649149362)
,p_item_default=>'to_char(sysdate - 30, ''YYYY-MM-DD'')'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988529301486253196)
,p_name=>'P34_HASTA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988529301649149362)
,p_item_default=>'to_char(sysdate + 30, ''YYYY-MM-DD'')'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988529301171106963)
,p_name=>'P34_LOCALIDAD'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988529301649149362)
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select localidad d, localidad r from localidad order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>'Mi cuenta'
,p_alias=>'MI-CUENTA'
,p_step_title=>'Mi cuenta'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988566806585984358)
,p_plug_name=>'Mis datos personales'
,p_static_id=>'mis-datos-personales'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('Tu usuario de inicio de sesi\00F3n sigue siendo el correo con el que te registraste.')
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988566806828425398)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar cambios'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806737384172)
,p_name=>'P40_APELLIDO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Apellidos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806376084767)
,p_name=>'P40_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>unistr('N\00FAmero de celular')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>10
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806683363025)
,p_name=>'P40_CORREO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Correo institucional'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806316133120)
,p_name=>'P40_DOCUMENTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Documento de identidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_cSize=>30
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806288495203)
,p_name=>'P40_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Nombre'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806720067393)
,p_name=>'P40_PROGRAMA'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Programa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nombre_programa d, nombre_programa r from programa where nombre_universidad = :P40_UNIVERSIDAD order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_lov_cascade_parent_items=>'P40_UNIVERSIDAD'
,p_ajax_items_to_submit=>'P40_UNIVERSIDAD'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566806742757168)
,p_name=>'P40_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(6988566806585984358)
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nombre_universidad d, nombre_universidad r from universidad order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988566807144831220)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar datos'
,p_static_id=>'cargar-datos'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select documento, nombre, apellido, nombre_universidad, nombre_programa, correo_institucional, numero_celular',
'  into :P40_DOCUMENTO, :P40_NOMBRE, :P40_APELLIDO, :P40_UNIVERSIDAD, :P40_PROGRAMA, :P40_CORREO, :P40_CELULAR',
'  from estudiante',
' where documento = (select documento from app_usuario where username = upper(:APP_USER));'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>6988566807326098099
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988566807506336989)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar datos'
,p_static_id=>'guardar-datos'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_dominio universidad.dominio_correo%type;',
'begin',
'    select dominio_correo into v_dominio',
'      from universidad',
'     where nombre_universidad = :P40_UNIVERSIDAD;',
'    if lower(:P40_CORREO) not like ''%@'' || lower(v_dominio) then',
'        raise_application_error(-20001, ''El correo debe pertenecer al dominio @'' || v_dominio);',
'    end if;',
'',
'    update estudiante',
'       set nombre               = :P40_NOMBRE,',
'           apellido             = :P40_APELLIDO,',
'           nombre_universidad   = :P40_UNIVERSIDAD,',
'           nombre_programa      = :P40_PROGRAMA,',
'           correo_institucional = lower(:P40_CORREO),',
'           numero_celular       = :P40_CELULAR',
'     where documento = (select documento from app_usuario where username = upper(:APP_USER));',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988566806828425398)
,p_process_success_message=>'Datos actualizados.'
,p_internal_uid=>6988566807049922071
);
end;
/
prompt --application/pages/page_00041
begin
wwv_flow_imp_page.create_page(
 p_id=>41
,p_name=>'Mis reservas'
,p_alias=>'MIS-RESERVAS'
,p_step_title=>'Mis reservas'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883156033642353053)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988566807148027166)
,p_plug_name=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('Se permite con al menos 2 horas de anticipaci\00F3n a la salida.')
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988566807828753405)
,p_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.id_viaje,',
'       to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') as salida,',
'       e.nombre || '' '' || e.apellido as conductor,',
'       veh.marca || '' '' || veh.modelo || '' ('' || veh.placa || '')'' as vehiculo,',
'       p.ubicacion_parada || '' ('' || pp.localidad || '')'' as punto_recogida,',
'       v.costo,',
'       v.estado as estado_viaje,',
'       s.estado_solicitud',
'  from solicitud s',
'  join viaje v         on v.id_viaje = s.id_viaje',
'  join vehiculo veh    on veh.placa = v.placa',
'  join estudiante e    on e.documento = veh.documento',
'  join parada p        on p.id_viaje = s.id_viaje and p.orden = s.orden',
'  join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
' where s.documento = (select documento from app_usuario where username = upper(:APP_USER))',
' order by v.fecha_hora_salida desc'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807615197097)
,p_query_column_id=>3
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807758928409)
,p_query_column_id=>6
,p_column_alias=>'COSTO'
,p_column_display_sequence=>60
,p_column_heading=>'Costo'
,p_column_format=>'FML999G999'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807619924783)
,p_query_column_id=>8
,p_column_alias=>'ESTADO_SOLICITUD'
,p_column_display_sequence=>80
,p_column_heading=>'Estado solicitud'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807686498142)
,p_query_column_id=>7
,p_column_alias=>'ESTADO_VIAJE'
,p_column_display_sequence=>70
,p_column_heading=>'Estado viaje'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807591786515)
,p_query_column_id=>1
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>10
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807675764070)
,p_query_column_id=>5
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>50
,p_column_heading=>'Punto de recogida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807356437016)
,p_query_column_id=>2
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807836117139)
,p_query_column_id=>4
,p_column_alias=>'VEHICULO'
,p_column_display_sequence=>40
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988566807879424678)
,p_plug_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>'Elige el viaje y el punto donde quieres que te recojan. El conductor debe aceptar la solicitud.'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988566807588533658)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988566807148027166)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar solicitud'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(6988566807642311121)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(6988566807879424678)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Solicitar cupo'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566807631130255)
,p_name=>'P41_CANCELAR'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988566807148027166)
,p_prompt=>'Solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''Viaje '' || s.id_viaje || '' | '' || to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') || '' ('' || s.estado_solicitud || '')'' d, s.id_viaje r',
'  from solicitud s',
'  join viaje v on v.id_viaje = s.id_viaje',
' where s.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'   and s.estado_solicitud in (''pendiente'', ''aceptada'')',
'   and v.estado = ''programado''',
' order by v.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566807060423414)
,p_name=>'P41_PARADA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(6988566807879424678)
,p_prompt=>'Punto de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select p.orden || ''. '' || p.ubicacion_parada || '' ('' || pp.localidad || '')'' d, p.orden r from parada p join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada where p.id_viaje = :P41_VIAJE order by p.orden'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_lov_cascade_parent_items=>'P41_VIAJE'
,p_ajax_items_to_submit=>'P41_VIAJE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(6988566807459345741)
,p_name=>'P41_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(6988566807879424678)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''Viaje '' || v.id_viaje || '' | '' || to_char(v.fecha_hora_salida, ''YYYY-MM-DD HH24:MI'') || '' | '' || v.ruta_general || '' | $'' || v.costo d,',
'       v.id_viaje r',
'  from viaje v',
' where v.estado = ''programado''',
'   and v.fecha_hora_salida > systimestamp',
' order by v.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cSize=>30
,p_field_template=>2530188257487313616
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988566807011199742)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_salida viaje.fecha_hora_salida%type;',
'begin',
'    select v.fecha_hora_salida into v_salida',
'      from viaje v',
'      join solicitud s on s.id_viaje = v.id_viaje',
'     where s.id_viaje = :P41_CANCELAR',
'       and s.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'       and s.estado_solicitud in (''pendiente'', ''aceptada'');',
'    if v_salida - systimestamp < interval ''2'' hour then',
unistr('        raise_application_error(-20001, ''Solo puedes cancelar con al menos 2 horas de anticipaci\00F3n.'');'),
'    end if;',
'',
'    update solicitud',
'       set estado_solicitud = ''cancelada''',
'     where id_viaje = :P41_CANCELAR',
'       and documento = (select documento from app_usuario where username = upper(:APP_USER));',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988566807588533658)
,p_process_success_message=>'Solicitud cancelada.'
,p_internal_uid=>6988566807065964767
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(6988566807996996998)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    v_estado viaje.estado%type;',
'    v_salida viaje.fecha_hora_salida%type;',
'    v_existe number;',
'begin',
'    select estado, fecha_hora_salida into v_estado, v_salida',
'      from viaje',
'     where id_viaje = :P41_VIAJE;',
'    if v_estado <> ''programado'' or v_salida <= systimestamp then',
'        raise_application_error(-20001, ''El viaje ya no admite reservas.'');',
'    end if;',
'',
'    select count(*) into v_existe',
'      from solicitud',
'     where documento = (select documento from app_usuario where username = upper(:APP_USER))',
'       and id_viaje = :P41_VIAJE;',
'    if v_existe > 0 then',
'        raise_application_error(-20002, ''Ya tienes una solicitud para este viaje.'');',
'    end if;',
'',
'    insert into solicitud (documento, id_viaje, orden, estado_solicitud, fecha_solicitud)',
'    values ((select documento from app_usuario where username = upper(:APP_USER)), :P41_VIAJE, :P41_PARADA, ''pendiente'', systimestamp);',
'',
'    apex_util.clear_page_cache(41);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(6988566807642311121)
,p_process_success_message=>'Solicitud enviada al conductor.'
,p_internal_uid=>6988566807590570786
);
end;
/
prompt --application/pages/page_00042
begin
wwv_flow_imp_page.create_page(
 p_id=>42
,p_name=>'Tablero del pasajero'
,p_alias=>'TABLERO-PASAJERO'
,p_step_title=>'Tablero del pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883156033642353053)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988566807256184756)
,p_plug_name=>unistr('Gastos por d\00EDa')
,p_static_id=>unistr('gastos-por-d\00EDa')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988566807455944423)
,p_region_id=>wwv_flow_imp.id(6988566807256184756)
,p_chart_type=>'bar'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988566807701425445)
,p_chart_id=>wwv_flow_imp.id(6988566807455944423)
,p_static_id=>unistr('gastos-por-d\00EDa')
,p_seq=>10
,p_name=>unistr('Gastos por d\00EDa')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select to_char(v.fecha_hora_salida, ''YYYY-MM-DD'') as etiqueta,',
'       sum(v.costo) as valor',
'  from solicitud s',
'  join viaje v on v.id_viaje = s.id_viaje',
' where s.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'   and s.estado_solicitud = ''aceptada''',
'   and v.estado = ''completado''',
' group by to_char(v.fecha_hora_salida, ''YYYY-MM-DD'')',
' order by 1'))
,p_series_type=>'bar'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988566807209676407)
,p_chart_id=>wwv_flow_imp.id(6988566807455944423)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988566807796749154)
,p_chart_id=>wwv_flow_imp.id(6988566807455944423)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Gastos ($)'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(6988566807810585134)
,p_name=>'Mis indicadores'
,p_static_id=>'mis-indicadores'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--dash:t-BadgeList--fluid'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with ms as (',
'    select s.id_viaje, s.orden, s.estado_solicitud, v.estado as estado_viaje, v.costo, v.distancia, v.duracion',
'      from solicitud s',
'      join viaje v on v.id_viaje = s.id_viaje',
'     where s.documento = (select documento from app_usuario where username = upper(:APP_USER))',
'), hechos as (',
'    select * from ms where estado_solicitud = ''aceptada'' and estado_viaje = ''completado''',
')',
'select (select count(*) from hechos) as viajes,',
'       (select max(localidad) keep (dense_rank first order by n desc)',
'          from (select pp.localidad, count(*) as n',
'                  from ms',
'                  join parada p        on p.id_viaje = ms.id_viaje and p.orden = ms.orden',
'                  join punto_parada pp on pp.ubicacion_parada = p.ubicacion_parada',
'                 group by pp.localidad)) as zona,',
'       (select to_char(nvl(sum(costo), 0), ''FM$999G999G999'') from hechos) as gastos,',
'       (select nvl(round(avg(distancia), 1), 0) from hechos) as distancia_prom,',
'       (select nvl(round(avg(duracion)), 0) from hechos) as tiempo_prom',
'  from dual'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807547022357)
,p_query_column_id=>4
,p_column_alias=>'DISTANCIA_PROM'
,p_column_display_sequence=>40
,p_column_heading=>'Distancia prom. (km)'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807419620384)
,p_query_column_id=>3
,p_column_alias=>'GASTOS'
,p_column_display_sequence=>30
,p_column_heading=>'Total gastado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807178908960)
,p_query_column_id=>5
,p_column_alias=>'TIEMPO_PROM'
,p_column_display_sequence=>50
,p_column_heading=>'Tiempo prom. (min)'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807318598923)
,p_query_column_id=>1
,p_column_alias=>'VIAJES'
,p_column_display_sequence=>10
,p_column_heading=>'Viajes tomados'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(6988566807200869998)
,p_query_column_id=>2
,p_column_alias=>'ZONA'
,p_column_display_sequence=>20
,p_column_heading=>unistr('Zona m\00E1s pedida')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988566807775203218)
,p_plug_name=>'Mis solicitudes por estado'
,p_static_id=>'mis-solicitudes-por-estado'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(6988566807334354075)
,p_region_id=>wwv_flow_imp.id(6988566807775203218)
,p_chart_type=>'pie'
,p_height=>'360'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_no_data_found_message=>'No hay datos para el filtro seleccionado.'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(6988566807388735248)
,p_chart_id=>wwv_flow_imp.id(6988566807334354075)
,p_static_id=>'mis-solicitudes-por-estado'
,p_seq=>10
,p_name=>'Mis solicitudes por estado'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select estado_solicitud as etiqueta, count(*) as valor',
'  from solicitud',
' where documento = (select documento from app_usuario where username = upper(:APP_USER))',
' group by estado_solicitud'))
,p_series_type=>'pie'
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'ETIQUETA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988566807250663279)
,p_chart_id=>wwv_flow_imp.id(6988566807334354075)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(6988566807746586948)
,p_chart_id=>wwv_flow_imp.id(6988566807334354075)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>unistr('Mis rese\00F1as')
,p_alias=>'MIS-RESENAS'
,p_step_title=>unistr('Mis rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 50 - Mis rese\00F1as (pasajero): RF1 escribir, RF2 editar, RF3 eliminar, RF5 ver las propias'),
'var P = { pendientes: [], mias: [], editando: null };',
'',
'function cargar() {',
'  WA.cargando(''#wa-mias'');',
'  return Promise.all([',
'    WA.datos(''VIAJES_PASAJERO''),',
'    WA.api(''GET'', ''/mongodb/resenas'', { documento_pasajero: ''MIDOC'', incluir_eliminadas: ''true'' })',
'  ]).then(function (r) {',
'    P.mias = (r[1].resenas || []).sort(function (a, b) { return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion)); });',
'    var resenados = P.mias.map(function (x) { return String(x.idViaje); });',
unistr('    // Solo se puede rese\00F1ar una vez cada viaje (aunque la rese\00F1a se haya eliminado)'),
'    P.pendientes = r[0].filter(function (v) { return resenados.indexOf(String(v.id_viaje)) < 0; });',
'    $(''#wa-viaje'').html(P.pendientes.length',
'      ? P.pendientes.map(function (v, i) {',
unistr('          return ''<option value="'' + i + ''">Viaje '' + v.id_viaje + '' \00B7 '' + WA.e(v.fecha) + '' \00B7 '' + WA.e(v.conductor_nombre) + '' \00B7 '' + WA.e(v.ruta) + ''</option>'';'),
'        }).join('''')',
unistr('      : ''<option value="">No tienes viajes completados pendientes por rese\00F1ar</option>'');'),
'    $(''#wa-publicar'').prop(''disabled'', !P.pendientes.length);',
'    pintarMias();',
'  }).catch(function (e) { $(''#wa-mias'').html(''''); WA.err(e); });',
'}',
'',
'function pintarMias() {',
'  $(''#wa-mias'').html(WA.tabla([',
'    [''Viaje'', function (r) { return WA.e(r.idViaje); }],',
'    [''Conductor'', function (r) { return WA.e(r.nombreConductor || r.documentoConductor); }],',
'    [''Fecha'', function (r) { return WA.fecha(r.fechaCreacion); }],',
unistr('    [''Calificaci\00F3n'', function (r) { return WA.est(r.estrellas); }],'),
'    [''Comentario'', function (r) {',
'      return WA.e(r.comentario) + (r.respuestaConductor',
'        ? ''<div class="wa-resp"><b>Respuesta del conductor:</b> '' + WA.e(r.respuestaConductor) + ''</div>'' : '''');',
'    }],',
unistr('    [''\00BFRespondida?'', function (r) { return r.respuestaConductor ? ''S\00ED'' : ''No''; }],'),
'    [''Estado'', function (r) { return WA.chip(r.estado) + (r.eliminadaPor ? ''<div class="wa-sub">por '' + WA.e(r.eliminadaPor) + ''</div>'' : ''''); }],',
'    ['''', function (r, i) {',
'      return r.estado === ''eliminada'' ? '''' :',
'        ''<button type="button" class="t-Button t-Button--small wa-btn-editar" data-i="'' + i + ''">Editar</button>'' +',
'        ''<button type="button" class="t-Button t-Button--small t-Button--danger wa-btn-eliminar" data-i="'' + i + ''">Eliminar</button>'';',
'    }]',
unistr('  ], P.mias, ''A\00FAn no has escrito rese\00F1as.''));'),
'}',
'',
'function init() {',
'  $(''#wa-publicar'').on(''click'', function () {',
'    var v = P.pendientes[$(''#wa-viaje'').val()];',
'    if (!v) { return; }',
'    WA.ocupado(this, WA.api(''POST'', ''/mongodb/resenas/crear'', {',
'      documento_conductor: v.conductor_documento,',
'      documento_pasajero: ''MIDOC'',',
'      id_viaje: v.id_viaje,',
'      estrellas: $(''#wa-estrellas'').val(),',
'      comentario: $(''#wa-comentario'').val()',
'    })).then(function () {',
'      $(''#wa-comentario'').val('''');',
unistr('      WA.ok(''Rese\00F1a publicada.'');'),
'      return cargar();',
'    }).catch(WA.err);',
'  });',
'',
'  $(''#wa-mias'').on(''click'', ''.wa-btn-editar'', function () {',
'    var r = P.mias[$(this).data(''i'')];',
'    P.editando = r;',
unistr('    $(''#wa-editar-titulo'').text(''\00B7 viaje '' + r.idViaje);'),
'    $(''#wa-editar-estrellas'').val(String(r.estrellas));',
'    $(''#wa-editar-comentario'').val(r.comentario || '''');',
'    $(''#wa-editar'').show()[0].scrollIntoView({ behavior: ''smooth'', block: ''center'' });',
'  });',
'',
'  $(''#wa-cancelar'').on(''click'', function () { P.editando = null; $(''#wa-editar'').hide(); });',
'',
'  $(''#wa-guardar'').on(''click'', function () {',
'    var r = P.editando;',
'    if (!r) { return; }',
'    WA.ocupado(this, WA.api(''POST'', ''/mongodb/resenas/editar'', {',
'      documento_pasajero: ''MIDOC'',',
'      id_viaje: r.idViaje,',
'      estrellas: $(''#wa-editar-estrellas'').val(),',
'      comentario: $(''#wa-editar-comentario'').val()',
'    })).then(function () {',
'      $(''#wa-editar'').hide();',
'      P.editando = null;',
unistr('      WA.ok(''Rese\00F1a actualizada.'');'),
'      return cargar();',
'    }).catch(WA.err);',
'  });',
'',
'  $(''#wa-mias'').on(''click'', ''.wa-btn-eliminar'', function () {',
'    var r = P.mias[$(this).data(''i'')];',
unistr('    apex.message.confirm(''\00BFEliminar tu rese\00F1a del viaje '' + r.idViaje + ''? Dejar\00E1 de ser visible para los dem\00E1s.'', function (ok) {'),
'      if (!ok) { return; }',
'      WA.api(''POST'', ''/mongodb/resenas/eliminar-pasajero'', { documento_pasajero: ''MIDOC'', id_viaje: r.idViaje })',
unistr('        .then(function () { WA.ok(''Rese\00F1a eliminada.''); return cargar(); })'),
'        .catch(WA.err);',
'    });',
'  });',
'',
'  cargar();',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883156033642353053)
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010003)
,p_plug_name=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div class="wa-seccion">Escribir una rese\00F1a (RF1)</div>'),
'<div class="wa-form">',
'  <label class="wa-ancho">Viaje completado',
unistr('    <select id="wa-viaje"><option>Cargando\2026</option></select>'),
'  </label>',
unistr('  <label>Calificaci\00F3n'),
'    <select id="wa-estrellas">',
'      <option value="5">5 - Excelente</option><option value="4">4 - Bueno</option>',
'      <option value="3">3 - Regular</option><option value="2">2 - Malo</option><option value="1">1 - Muy malo</option>',
'    </select>',
'  </label>',
'  <label class="wa-ancho">Comentario',
unistr('    <textarea id="wa-comentario" maxlength="500" placeholder="\00BFC\00F3mo fue el viaje?"></textarea>'),
'  </label>',
unistr('  <button type="button" id="wa-publicar" class="t-Button t-Button--hot">Publicar rese\00F1a</button>'),
'</div>',
'',
'<div id="wa-editar" class="wa-panel" style="display: none">',
unistr('  <div class="wa-seccion" style="margin-top: 0">Editar rese\00F1a (RF2) <span id="wa-editar-titulo"></span></div>'),
'  <div class="wa-form">',
unistr('    <label>Calificaci\00F3n'),
'      <select id="wa-editar-estrellas">',
'        <option value="5">5</option><option value="4">4</option><option value="3">3</option><option value="2">2</option><option value="1">1</option>',
'      </select>',
'    </label>',
'    <label class="wa-ancho">Comentario',
'      <textarea id="wa-editar-comentario" maxlength="500"></textarea>',
'    </label>',
'    <button type="button" id="wa-guardar" class="t-Button t-Button--hot">Guardar cambios</button>',
'    <button type="button" id="wa-cancelar" class="t-Button">Cancelar</button>',
'  </div>',
'</div>',
'',
unistr('<div class="wa-seccion">Mis rese\00F1as (RF5)</div>'),
'<div id="wa-mias"></div>'))
);
end;
/
prompt --application/pages/page_00051
begin
wwv_flow_imp_page.create_page(
 p_id=>51
,p_name=>unistr('Rese\00F1as de conductores')
,p_alias=>'RESENAS-CONDUCTORES'
,p_step_title=>unistr('Rese\00F1as de conductores')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 51 - Rese\00F1as de un conductor (RF4): p\00FAblicas, ordenadas por fecha o utilidad, paginadas'),
'var P = { resenas: [], pagina: 1 };',
'',
'function buscar() {',
'  var doc = $(''#wa-conductor'').val();',
'  if (!doc) { return; }',
'  WA.cargando(''#wa-lista'');',
'  $(''#wa-resumen'').html('''');',
'  WA.api(''GET'', ''/mongodb/resenas'', { documento_conductor: doc }).then(function (r) {',
unistr('    // Solo rese\00F1as visibles (la API ya excluye las eliminadas)'),
'    P.resenas = (r.resenas || []).filter(function (x) { return x.estado === ''publicada'' || x.estado === ''destacada''; });',
'    P.pagina = 1;',
'    pintar();',
'  }).catch(function (e) { $(''#wa-lista'').html(''''); WA.err(e); });',
'}',
'',
'function pintar() {',
'  var orden = $(''#wa-orden'').val();',
'  var tam = Number($(''#wa-tam'').val());',
'  var lista = P.resenas.slice().sort(function (a, b) {',
'    if (orden === ''utilidad'' && (b.votosUtiles || 0) !== (a.votosUtiles || 0)) { return (b.votosUtiles || 0) - (a.votosUtiles || 0); }',
'    return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion));',
'  });',
'  var paginas = Math.max(1, Math.ceil(lista.length / tam));',
'  P.pagina = Math.min(Math.max(1, P.pagina), paginas);',
'  var prom = lista.length ? lista.reduce(function (s, x) { return s + Number(x.estrellas); }, 0) / lista.length : null;',
'',
'  $(''#wa-resumen'').html(lista.length',
unistr('    ? ''<b>'' + WA.e($(''#wa-conductor'')[0].selectedOptions[0].text) + ''</b> \00B7 '' + WA.est(prom) + '' '' + WA.num(prom) +'),
unistr('      '' de 5 \00B7 '' + lista.length + '' rese\00F1a(s) p\00FAblicas'''),
'    : '''');',
'  $(''#wa-lista'').html(WA.tabla([',
'    [''Fecha'', function (r) { return WA.fecha(r.fechaCreacion); }],',
unistr('    [''Calificaci\00F3n'', function (r) { return WA.est(r.estrellas); }],'),
'    [''Comentario'', function (r) {',
'      return (r.estado === ''destacada'' ? WA.chip(''destacada'') + '' '' : '''') + WA.e(r.comentario) +',
'        (r.respuestaConductor ? ''<div class="wa-resp"><b>Respuesta del conductor:</b> '' + WA.e(r.respuestaConductor) + ''</div>'' : '''');',
'    }],',
'    [''Viaje'', function (r) { return WA.e(r.idViaje); }],',
unistr('    [''Votos \00FAtiles'', function (r) { return WA.e(r.votosUtiles || 0); }]'),
'  ], lista.slice((P.pagina - 1) * tam, P.pagina * tam),',
unistr('     $(''#wa-conductor'').val() ? ''Este conductor no tiene rese\00F1as p\00FAblicas.'' : ''Seleccione un conductor para ver sus rese\00F1as.''));'),
unistr('  $(''#wa-pagina'').text(''P\00E1gina '' + P.pagina + '' de '' + paginas);'),
'  $(''#wa-ant'').prop(''disabled'', P.pagina <= 1);',
'  $(''#wa-sig'').prop(''disabled'', P.pagina >= paginas);',
'}',
'',
'function init() {',
'  WA.datos(''CONDUCTORES'').then(function (f) {',
unistr('    $(''#wa-conductor'').html(''<option value="">Seleccione un conductor\2026</option>'' + f.map(function (c) {'),
'      return ''<option value="'' + WA.e(c.documento) + ''">'' + WA.e(c.nombre) + '' ('' + WA.e(c.documento) + '')</option>'';',
'    }).join(''''));',
'  }).catch(WA.err);',
'  $(''#wa-conductor'').on(''change'', buscar);',
'  $(''#wa-orden'').on(''change'', function () { P.pagina = 1; pintar(); });',
'  $(''#wa-tam'').on(''change'', function () { P.pagina = 1; pintar(); });',
'  $(''#wa-ant'').on(''click'', function () { P.pagina--; pintar(); });',
'  $(''#wa-sig'').on(''click'', function () { P.pagina++; pintar(); });',
'  pintar();',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010005)
,p_plug_name=>unistr('Rese\00F1as de conductores')
,p_static_id=>unistr('rese\00F1as-de-conductores')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="wa-form">',
'  <label class="wa-ancho">Conductor',
unistr('    <select id="wa-conductor"><option>Cargando\2026</option></select>'),
'  </label>',
'  <label>Ordenar por',
'    <select id="wa-orden">',
unistr('      <option value="fecha">M\00E1s recientes</option>'),
unistr('      <option value="utilidad">M\00E1s \00FAtiles</option>'),
'    </select>',
'  </label>',
unistr('  <label>Por p\00E1gina'),
'    <select id="wa-tam"><option>5</option><option selected>10</option><option>20</option></select>',
'  </label>',
'</div>',
'<div id="wa-resumen" class="wa-resumen"></div>',
'<div id="wa-lista"></div>',
'<div class="wa-pager">',
'  <button type="button" id="wa-ant" class="t-Button t-Button--small">&larr; Anterior</button>',
'  <span id="wa-pagina"></span>',
'  <button type="button" id="wa-sig" class="t-Button t-Button--small">Siguiente &rarr;</button>',
'</div>'))
);
end;
/
prompt --application/pages/page_00052
begin
wwv_flow_imp_page.create_page(
 p_id=>52
,p_name=>unistr('Rese\00F1as recibidas')
,p_alias=>'RESENAS-RECIBIDAS'
,p_step_title=>unistr('Rese\00F1as recibidas')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 52 - Rese\00F1as recibidas (conductor): RF9 ver todas, RF7 responder, RF8 eliminar'),
'var P = { resenas: [], vista: [], actual: null };',
'',
'function cargar() {',
'  WA.cargando(''#wa-lista'');',
'  return WA.api(''GET'', ''/mongodb/resenas'', { documento_conductor: ''MIDOC'', incluir_eliminadas: ''true'' }).then(function (r) {',
'    P.resenas = r.resenas || [];',
'    pintar();',
'  }).catch(function (e) { $(''#wa-lista'').html(''''); WA.err(e); });',
'}',
'',
'function pintar() {',
'  var orden = $(''#wa-orden'').val(), filtro = $(''#wa-filtro'').val();',
'  P.vista = P.resenas.filter(function (r) {',
'    if (filtro === ''eliminada'') { return r.estado === ''eliminada''; }',
'    if (filtro === ''sin'') { return r.estado !== ''eliminada'' && !r.respuestaConductor; }',
'    if (filtro === ''con'') { return !!r.respuestaConductor; }',
'    return true;',
'  }).sort(function (a, b) {',
'    if (orden === ''calificacion'' && a.estrellas !== b.estrellas) { return b.estrellas - a.estrellas; }',
'    if (orden === ''calificacion_asc'' && a.estrellas !== b.estrellas) { return a.estrellas - b.estrellas; }',
'    return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion));',
'  });',
'',
'  var visibles = P.resenas.filter(function (r) { return r.estado !== ''eliminada''; });',
'  var prom = visibles.length ? visibles.reduce(function (s, r) { return s + Number(r.estrellas); }, 0) / visibles.length : null;',
'  var resp = visibles.filter(function (r) { return r.respuestaConductor; }).length;',
'  $(''#wa-resumen'').html(P.resenas.length',
unistr('    ? WA.est(prom) + '' <b>'' + WA.num(prom) + ''</b> de 5 \00B7 '' + visibles.length + '' visibles \00B7 '' +'),
unistr('      (P.resenas.length - visibles.length) + '' eliminadas \00B7 '' + resp + '' respondidas'''),
'    : '''');',
'',
'  $(''#wa-lista'').html(WA.tabla([',
'    [''Viaje'', function (r) { return WA.e(r.idViaje); }],',
'    [''Pasajero'', function (r) { return WA.nombre(r.documentoPasajero); }],',
'    [''Fecha'', function (r) { return WA.fecha(r.fechaCreacion); }],',
unistr('    [''Calificaci\00F3n'', function (r) { return WA.est(r.estrellas); }],'),
'    [''Comentario'', function (r) {',
'      return WA.e(r.comentario) + (r.respuestaConductor',
'        ? ''<div class="wa-resp"><b>Tu respuesta:</b> '' + WA.e(r.respuestaConductor) + ''</div>'' : '''');',
'    }],',
unistr('    [''Respondida'', function (r) { return r.respuestaConductor ? ''S\00ED'' : ''No''; }],'),
'    [''Estado'', function (r) { return WA.chip(r.estado) + (r.eliminadaPor ? ''<div class="wa-sub">por '' + WA.e(r.eliminadaPor) + ''</div>'' : ''''); }],',
'    ['''', function (r, i) {',
'      return r.estado === ''eliminada'' ? '''' :',
'        ''<button type="button" class="t-Button t-Button--small wa-btn-responder" data-i="'' + i + ''">'' +',
'          (r.respuestaConductor ? ''Editar respuesta'' : ''Responder'') + ''</button>'' +',
'        ''<button type="button" class="t-Button t-Button--small t-Button--danger wa-btn-eliminar" data-i="'' + i + ''">Eliminar</button>'';',
'    }]',
unistr('  ], P.vista, ''No hay rese\00F1as para mostrar.''));'),
'}',
'',
'function init() {',
'  $(''#wa-orden, #wa-filtro'').on(''change'', pintar);',
'',
'  $(''#wa-lista'').on(''click'', ''.wa-btn-responder'', function () {',
'    var r = P.vista[$(this).data(''i'')];',
'    P.actual = r;',
unistr('    $(''#wa-responder-titulo'').text(''\00B7 viaje '' + r.idViaje);'),
unistr('    $(''#wa-responder-original'').text(''\201C'' + (r.comentario || '''') + ''\201D'');'),
'    $(''#wa-respuesta'').val(r.respuestaConductor || '''');',
'    $(''#wa-responder'').show()[0].scrollIntoView({ behavior: ''smooth'', block: ''center'' });',
'  });',
'',
'  $(''#wa-cancelar'').on(''click'', function () { P.actual = null; $(''#wa-responder'').hide(); });',
'',
'  $(''#wa-enviar'').on(''click'', function () {',
'    var r = P.actual, texto = $.trim($(''#wa-respuesta'').val());',
'    if (!r) { return; }',
'    if (!texto) { WA.err(''Escriba la respuesta.''); return; }',
'    WA.ocupado(this, WA.api(''POST'', ''/mongodb/resenas/responder'', {',
'      documento_conductor: ''MIDOC'',',
'      documento_pasajero: r.documentoPasajero,',
'      id_viaje: r.idViaje,',
'      respuesta: texto',
'    })).then(function () {',
'      $(''#wa-responder'').hide();',
'      P.actual = null;',
'      WA.ok(''Respuesta publicada.'');',
'      return cargar();',
'    }).catch(WA.err);',
'  });',
'',
'  $(''#wa-lista'').on(''click'', ''.wa-btn-eliminar'', function () {',
'    var r = P.vista[$(this).data(''i'')];',
unistr('    apex.message.confirm(''\00BFEliminar la rese\00F1a del viaje '' + r.idViaje + ''? Solo debe hacerse si es ofensiva o falsa. Quedar\00E1 registrada como eliminada por el conductor.'', function (ok) {'),
'      if (!ok) { return; }',
'      WA.api(''POST'', ''/mongodb/resenas/eliminar'', {',
'        documento_conductor: ''MIDOC'', documento_pasajero: r.documentoPasajero, id_viaje: r.idViaje',
unistr('      }).then(function () { WA.ok(''Rese\00F1a eliminada.''); return cargar(); }).catch(WA.err);'),
'    });',
'  });',
'',
'  WA.cargarNombres().catch(function () {}).then(cargar);',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010007)
,p_plug_name=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="wa-form">',
'  <label>Ordenar por',
'    <select id="wa-orden">',
'      <option value="fecha">Fecha (recientes primero)</option>',
unistr('      <option value="calificacion">Calificaci\00F3n (mayor primero)</option>'),
unistr('      <option value="calificacion_asc">Calificaci\00F3n (menor primero)</option>'),
'    </select>',
'  </label>',
'  <label>Mostrar',
'    <select id="wa-filtro">',
'      <option value="todas">Todas</option>',
'      <option value="sin">Sin responder</option>',
'      <option value="con">Respondidas</option>',
'      <option value="eliminada">Eliminadas</option>',
'    </select>',
'  </label>',
'</div>',
'<div id="wa-resumen" class="wa-resumen"></div>',
'',
'<div id="wa-responder" class="wa-panel" style="display: none">',
unistr('  <div class="wa-seccion" style="margin-top: 0">Responder rese\00F1a (RF7) <span id="wa-responder-titulo"></span></div>'),
'  <div id="wa-responder-original" class="wa-sub" style="margin-bottom: .5rem"></div>',
'  <div class="wa-form">',
unistr('    <label class="wa-ancho">Respuesta p\00FAblica'),
'      <textarea id="wa-respuesta" maxlength="500"></textarea>',
'    </label>',
'    <button type="button" id="wa-enviar" class="t-Button t-Button--hot">Publicar respuesta</button>',
'    <button type="button" id="wa-cancelar" class="t-Button">Cancelar</button>',
'  </div>',
'</div>',
'',
'<div id="wa-lista"></div>'))
);
end;
/
prompt --application/pages/page_00053
begin
wwv_flow_imp_page.create_page(
 p_id=>53
,p_name=>'Calificar pasajeros'
,p_alias=>'CALIFICAR-PASAJEROS'
,p_step_title=>'Calificar pasajeros'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 53 - Calificar pasajeros (RF6): una calificaci\00F3n por pasajero y viaje completado'),
'var P = { pendientes: [], dadas: [] };',
'',
'function cargar() {',
'  WA.cargando(''#wa-dadas'');',
'  return Promise.all([',
'    WA.datos(''PASAJEROS_CONDUCTOR''),',
'    WA.api(''GET'', ''/mongodb/calificaciones'', { documento_conductor: ''MIDOC'' })',
'  ]).then(function (r) {',
'    P.dadas = (r[1].calificaciones || []).sort(function (a, b) { return String(b.fechaCreacion).localeCompare(String(a.fechaCreacion)); });',
'    var hechas = P.dadas.map(function (c) { return c.idViaje + ''|'' + c.documentoPasajero; });',
'    P.pendientes = r[0].filter(function (p) { return hechas.indexOf(p.id_viaje + ''|'' + p.pasajero_documento) < 0; });',
'    $(''#wa-par'').html(P.pendientes.length',
'      ? P.pendientes.map(function (p, i) {',
unistr('          return ''<option value="'' + i + ''">'' + WA.e(p.pasajero_nombre) + '' \00B7 viaje '' + p.id_viaje + '' \00B7 '' + WA.e(p.fecha) + ''</option>'';'),
'        }).join('''')',
'      : ''<option value="">No tienes pasajeros pendientes por calificar</option>'');',
'    $(''#wa-calificar'').prop(''disabled'', !P.pendientes.length);',
'    $(''#wa-dadas'').html(WA.tabla([',
'      [''Viaje'', function (c) { return WA.e(c.idViaje); }],',
'      [''Pasajero'', function (c) { return WA.nombre(c.documentoPasajero); }],',
'      [''Fecha'', function (c) { return WA.fecha(c.fechaCreacion); }],',
unistr('      [''Calificaci\00F3n'', function (c) { return WA.est(c.estrellas); }],'),
unistr('      [''Comentario'', function (c) { return WA.e(c.comentario || ''\2014''); }]'),
unistr('    ], P.dadas, ''A\00FAn no has calificado pasajeros.''));'),
'    perfil();',
'  }).catch(function (e) { $(''#wa-dadas'').html(''''); WA.err(e); });',
'}',
'',
'// Las calificaciones recibidas por un pasajero son visibles para los conductores',
'function perfil() {',
'  var p = P.pendientes[$(''#wa-par'').val()];',
'  if (!p) { $(''#wa-perfil'').html(''<div class="wa-vacio">Seleccione un pasajero.</div>''); return; }',
'  WA.cargando(''#wa-perfil'');',
'  WA.api(''GET'', ''/mongodb/calificaciones'', { documento_pasajero: p.pasajero_documento }).then(function (r) {',
'    var c = r.calificaciones || [];',
'    var prom = c.length ? c.reduce(function (s, x) { return s + Number(x.estrellas); }, 0) / c.length : null;',
unistr('    $(''#wa-perfil'').html(''<div class="wa-resumen"><b>'' + WA.e(p.pasajero_nombre) + ''</b> \00B7 '' +'),
unistr('      (c.length ? WA.est(prom) + '' '' + WA.num(prom) + '' de 5 \00B7 '' + c.length + '' calificaci\00F3n(es) recibidas'' : ''sin calificaciones todav\00EDa'') +'),
'      ''</div>'' + (c.length ? WA.tabla([',
'        [''Fecha'', function (x) { return WA.fecha(x.fechaCreacion); }],',
'        [''Conductor'', function (x) { return WA.nombre(x.documentoConductor); }],',
unistr('        [''Calificaci\00F3n'', function (x) { return WA.est(x.estrellas); }],'),
unistr('        [''Comentario'', function (x) { return WA.e(x.comentario || ''\2014''); }]'),
'      ], c.slice(0, 10)) : ''''));',
'  }).catch(function (e) { $(''#wa-perfil'').html(''''); WA.err(e); });',
'}',
'',
'function init() {',
'  $(''#wa-par'').on(''change'', perfil);',
'  $(''#wa-calificar'').on(''click'', function () {',
'    var p = P.pendientes[$(''#wa-par'').val()];',
'    if (!p) { return; }',
'    WA.ocupado(this, WA.api(''POST'', ''/mongodb/calificaciones/crear'', {',
'      documento_conductor: ''MIDOC'',',
'      documento_pasajero: p.pasajero_documento,',
'      id_viaje: p.id_viaje,',
'      estrellas: $(''#wa-estrellas'').val(),',
'      comentario: $.trim($(''#wa-comentario'').val())',
'    })).then(function () {',
'      $(''#wa-comentario'').val('''');',
unistr('      WA.ok(''Calificaci\00F3n registrada.'');'),
'      return cargar();',
'    }).catch(WA.err);',
'  });',
'  WA.cargarNombres().catch(function () {}).then(cargar);',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010009)
,p_plug_name=>'Calificar pasajeros'
,p_static_id=>'calificar-pasajeros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="wa-seccion">Calificar a un pasajero (RF6)</div>',
'<div class="wa-form">',
'  <label class="wa-ancho">Pasajero y viaje completado',
unistr('    <select id="wa-par"><option>Cargando\2026</option></select>'),
'  </label>',
unistr('  <label>Calificaci\00F3n'),
'    <select id="wa-estrellas">',
'      <option value="5">5 - Excelente</option><option value="4">4 - Bueno</option>',
'      <option value="3">3 - Regular</option><option value="2">2 - Malo</option><option value="1">1 - Muy malo</option>',
'    </select>',
'  </label>',
'  <label class="wa-ancho">Comentario (opcional)',
'    <textarea id="wa-comentario" maxlength="500"></textarea>',
'  </label>',
'  <button type="button" id="wa-calificar" class="t-Button t-Button--hot">Calificar</button>',
'</div>',
'',
'<div class="wa-seccion">Perfil del pasajero seleccionado</div>',
'<div id="wa-perfil"></div>',
'',
'<div class="wa-seccion">Calificaciones que he dado</div>',
'<div id="wa-dadas"></div>'))
);
end;
/
prompt --application/pages/page_00054
begin
wwv_flow_imp_page.create_page(
 p_id=>54
,p_name=>unistr('Consultas de rese\00F1as')
,p_alias=>'CONSULTAS-RESENAS'
,p_step_title=>unistr('Consultas de rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 54 - Consultas de rese\00F1as: RFC1, RFC2, RFC3'),
'var MESES = ['''', ''Enero'', ''Febrero'', ''Marzo'', ''Abril'', ''Mayo'', ''Junio'', ''Julio'', ''Agosto'', ''Septiembre'', ''Octubre'', ''Noviembre'', ''Diciembre''];',
'',
'function opciones(sel, filas, valor, texto, primera) {',
'  $(sel).html((primera ? ''<option value="">'' + primera + ''</option>'' : '''') + filas.map(function (f) {',
'    return ''<option value="'' + WA.e(f[valor]) + ''">'' + WA.e(texto(f)) + ''</option>'';',
'  }).join(''''));',
'}',
'',
'function rfc1() {',
'  var desde = $(''#wa-c1-desde'').val(), hasta = $(''#wa-c1-hasta'').val();',
'  if (!desde || !hasta) { WA.err(''Indique las dos fechas.''); return; }',
'  if (desde > hasta) { WA.err(''La fecha inicial no puede ser posterior a la final.''); return; }',
'  WA.cargando(''#wa-r1'');',
'  WA.ocupado(''#wa-c1'', WA.api(''GET'', ''/mongodb/consultas/rfc1'', { fecha_inicio: desde, fecha_fin: hasta, zona: $(''#wa-c1-zona'').val() }))',
'    .then(function (r) {',
'      $(''#wa-r1'').html(WA.tabla([',
'        [''#'', function (x, i) { return i + 1; }],',
'        [''Conductor'', function (x) { return WA.e(x.nombreConductor) + ''<div class="wa-sub">'' + WA.e(x.documentoConductor) + ''</div>''; }],',
'        [''Promedio'', function (x) { return WA.est(x.promedio) + '' '' + WA.num(x.promedio); }],',
unistr('        [''Rese\00F1as'', function (x) { return WA.e(x.totalResenas); }],'),
'        [''Viajes completados'', function (x) { return WA.e(x.viajesCompletados); }]',
unistr('      ], r.resultados || [], ''No hay rese\00F1as en ese periodo.''));'),
'    }).catch(function (e) { $(''#wa-r1'').html(''''); WA.err(e); });',
'}',
'',
'function rfc2() {',
'  var doc = $(''#wa-c2-conductor'').val(), anio = $(''#wa-c2-anio'').val();',
unistr('  if (!doc || !anio) { WA.err(''Seleccione el conductor y el a\00F1o.''); return; }'),
'  WA.cargando(''#wa-r2'');',
'  WA.ocupado(''#wa-c2'', WA.api(''GET'', ''/mongodb/consultas/rfc2'', { documento_conductor: doc, anio: anio }))',
'    .then(function (r) {',
'      var f = (r.resultados || []).sort(function (a, b) { return a.mes - b.mes; });',
'      $(''#wa-r2'').html(WA.tabla([',
'        [''Mes'', function (x) { return MESES[x.mes] || x.mes; }],',
'        [''Promedio'', function (x) { return WA.num(x.promedio); }],',
'        ['''', function (x) { return WA.barra(x.promedio, 5); }],',
unistr('        [''Rese\00F1as'', function (x) { return WA.e(x.totalResenas); }]'),
unistr('      ], f, ''El conductor no tiene rese\00F1as en ese a\00F1o.''));'),
'    }).catch(function (e) { $(''#wa-r2'').html(''''); WA.err(e); });',
'}',
'',
'function rfc3() {',
'  var u = $(''#wa-c3-universidad'').val();',
'  if (!u) { WA.err(''Seleccione una universidad.''); return; }',
'  WA.cargando(''#wa-r3'');',
'  WA.ocupado(''#wa-c3'', WA.api(''GET'', ''/mongodb/consultas/rfc3'', { universidad: u }))',
'    .then(function (r) {',
'      $(''#wa-r3'').html(WA.tabla([',
'        [''Conductor'', function (x) { return WA.e(x.nombreConductor) + ''<div class="wa-sub">'' + WA.e(x.documentoConductor) + ''</div>''; }],',
'        [''Zonas'', function (x) { return WA.e((x.zonas || []).join('', '')); }],',
'        [''Promedio'', function (x) { return WA.num(x.promedio); }],',
'        [''Promedio zonal'', function (x) { return WA.num(x.promedioZonal); }],',
'        [''Diferencia'', function (x) { return WA.num(x.diferencia); }],',
unistr('        [''Rese\00F1as'', function (x) { return WA.e(x.totalResenas); }],'),
'        [''% respondidas'', function (x) { return WA.num(x.porcentajeRespondidas, 1) + '' %''; }],',
unistr('        [''Comparaci\00F3n'', function (x) {'),
'          var debajo = /debajo/i.test(x.comparacion || '''');',
'          return ''<span class="wa-chip'' + (debajo ? '' eliminada'' : '''') + ''">'' + WA.e(x.comparacion) + ''</span>'';',
'        }]',
unistr('      ], r.resultados || [], ''No hay conductores con rese\00F1as en esa universidad.''));'),
'    }).catch(function (e) { $(''#wa-r3'').html(''''); WA.err(e); });',
'}',
'',
'function init() {',
'  var hoy = WA.hoy();',
'  $(''#wa-c1-desde'').val(hoy.slice(0, 4) + ''-01-01'');',
'  $(''#wa-c1-hasta'').val(hoy);',
'  $(''#wa-c2-anio'').val(hoy.slice(0, 4));',
'  WA.datos(''LOCALIDADES'').then(function (f) { opciones(''#wa-c1-zona'', f, ''nombre'', function (x) { return x.nombre; }, ''Todas las zonas''); }).catch(WA.err);',
'  WA.datos(''CONDUCTORES'').then(function (f) {',
unistr('    opciones(''#wa-c2-conductor'', f, ''documento'', function (x) { return x.nombre + '' ('' + x.documento + '')''; }, ''Seleccione\2026'');'),
'  }).catch(WA.err);',
unistr('  WA.datos(''UNIVERSIDADES'').then(function (f) { opciones(''#wa-c3-universidad'', f, ''nombre'', function (x) { return x.nombre; }, ''Seleccione\2026''); }).catch(WA.err);'),
'  $(''#wa-c1'').on(''click'', rfc1);',
'  $(''#wa-c2'').on(''click'', rfc2);',
'  $(''#wa-c3'').on(''click'', rfc3);',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010011)
,p_plug_name=>unistr('Consultas de rese\00F1as')
,p_static_id=>unistr('consultas-de-rese\00F1as')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div class="wa-seccion">RFC1 \00B7 Conductores mejor calificados en un periodo</div>'),
'<div class="wa-form">',
'  <label>Desde <input type="date" id="wa-c1-desde"></label>',
'  <label>Hasta <input type="date" id="wa-c1-hasta"></label>',
'  <label>Zona',
'    <select id="wa-c1-zona"><option value="">Todas las zonas</option></select>',
'  </label>',
'  <button type="button" id="wa-c1" class="t-Button t-Button--hot">Consultar</button>',
'</div>',
'<div id="wa-r1"></div>',
'',
unistr('<div class="wa-seccion">RFC2 \00B7 Evoluci\00F3n mensual de la calificaci\00F3n de un conductor</div>'),
'<div class="wa-form">',
unistr('  <label class="wa-ancho">Conductor <select id="wa-c2-conductor"><option value="">Cargando\2026</option></select></label>'),
unistr('  <label>A\00F1o <input type="number" id="wa-c2-anio" min="2000" max="2100" step="1"></label>'),
'  <button type="button" id="wa-c2" class="t-Button t-Button--hot">Consultar</button>',
'</div>',
'<div id="wa-r2"></div>',
'',
unistr('<div class="wa-seccion">RFC3 \00B7 Reputaci\00F3n de los conductores de una universidad frente a su zona</div>'),
'<div class="wa-form">',
unistr('  <label class="wa-ancho">Universidad <select id="wa-c3-universidad"><option value="">Cargando\2026</option></select></label>'),
'  <button type="button" id="wa-c3" class="t-Button t-Button--hot">Consultar</button>',
'</div>',
'<div id="wa-r3"></div>'))
);
end;
/
prompt --application/pages/page_00055
begin
wwv_flow_imp_page.create_page(
 p_id=>55
,p_name=>unistr('Reputaci\00F3n del conductor')
,p_alias=>'REPUTACION-CONDUCTOR'
,p_step_title=>unistr('Reputaci\00F3n del conductor')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 55 - Tablero de reputaci\00F3n del conductor (RFA1)'),
'var MESES = ['''', ''Ene'', ''Feb'', ''Mar'', ''Abr'', ''May'', ''Jun'', ''Jul'', ''Ago'', ''Sep'', ''Oct'', ''Nov'', ''Dic''];',
'',
'function kpi(titulo, valor) { return ''<div class="wa-kpi"><span>'' + titulo + ''</span><b>'' + valor + ''</b></div>''; }',
'',
'function ver() {',
'  var desde = $(''#wa-desde'').val(), hasta = $(''#wa-hasta'').val();',
'  if (!desde || !hasta) { WA.err(''Indique las dos fechas.''); return; }',
'  if (desde > hasta) { WA.err(''La fecha inicial no puede ser posterior a la final.''); return; }',
'  WA.cargando(''#wa-kpis'');',
'  $(''#wa-dist, #wa-evol'').html('''');',
'  WA.ocupado(''#wa-ver'', WA.api(''GET'', ''/mongodb/consultas/rfa1'', { documento_conductor: ''MIDOC'', fecha_inicio: desde, fecha_fin: hasta }))',
'    .then(function (r) {',
'      var s = (r.resumen || [])[0] || {};',
'      $(''#wa-kpis'').html(',
unistr('        kpi(''Calificaci\00F3n promedio'', WA.num(s.promedio) + '' '' + WA.est(s.promedio)) +'),
unistr('        kpi(''Rese\00F1as recibidas'', s.totalResenas || 0) +'),
'        kpi(''% respondidas'', WA.num(s.porcentajeRespondidas || 0, 1) + '' %'') +',
unistr('        kpi(''P\00FAblicas'', s.publicas || 0) +'),
'        kpi(''Destacadas'', s.destacadas || 0) +',
unistr('        kpi(''Eliminadas por m\00ED'', s.eliminadasPorConductor || 0) +'),
'        kpi(''Eliminadas por el pasajero'', s.eliminadasPorPasajero || 0));',
'      var dist = r.distribucionEstrellas || [];',
'      var max = Math.max.apply(null, dist.map(function (d) { return d.cantidad; }).concat([1]));',
'      var porEstrella = [5, 4, 3, 2, 1].map(function (n) {',
'        var d = dist.filter(function (x) { return Number(x.estrellas) === n; })[0];',
'        return { estrellas: n, cantidad: d ? d.cantidad : 0 };',
'      });',
'      $(''#wa-dist'').html(WA.tabla([',
'        [''Estrellas'', function (x) { return WA.est(x.estrellas); }],',
'        ['''', function (x) { return WA.barra(x.cantidad, max); }],',
unistr('        [''Rese\00F1as'', function (x) { return x.cantidad; }]'),
'      ], porEstrella));',
'      var ev = (r.evolucionMensual || []).sort(function (a, b) { return (a.anio - b.anio) || (a.mes - b.mes); });',
'      $(''#wa-evol'').html(WA.tabla([',
'        [''Mes'', function (x) { return (MESES[x.mes] || x.mes) + '' '' + x.anio; }],',
'        [''Promedio'', function (x) { return WA.num(x.promedio); }],',
'        ['''', function (x) { return WA.barra(x.promedio, 5); }],',
unistr('        [''Rese\00F1as'', function (x) { return x.cantidad; }]'),
unistr('      ], ev, ''Sin rese\00F1as en el periodo.''));'),
'    }).catch(function (e) { $(''#wa-kpis'').html(''''); WA.err(e); });',
'}',
'',
'function init() {',
'  var hoy = WA.hoy();',
'  $(''#wa-desde'').val(hoy.slice(0, 4) + ''-01-01'');',
'  $(''#wa-hasta'').val(hoy);',
'  $(''#wa-ver'').on(''click'', ver);',
'  ver();',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883151057560350749)
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010013)
,p_plug_name=>unistr('Reputaci\00F3n del conductor')
,p_static_id=>unistr('reputaci\00F3n-del-conductor')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="wa-form">',
'  <label>Desde <input type="date" id="wa-desde"></label>',
'  <label>Hasta <input type="date" id="wa-hasta"></label>',
'  <button type="button" id="wa-ver" class="t-Button t-Button--hot">Actualizar</button>',
'</div>',
'<div id="wa-kpis" class="wa-kpis"></div>',
unistr('<div class="wa-seccion">Distribuci\00F3n de calificaciones</div>'),
'<div id="wa-dist"></div>',
unistr('<div class="wa-seccion">Evoluci\00F3n mensual</div>'),
'<div id="wa-evol"></div>'))
);
end;
/
prompt --application/pages/page_00056
begin
wwv_flow_imp_page.create_page(
 p_id=>56
,p_name=>unistr('Reputaci\00F3n del pasajero')
,p_alias=>'REPUTACION-PASAJERO'
,p_step_title=>unistr('Reputaci\00F3n del pasajero')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Utilidades compartidas por las p\00E1ginas de rese\00F1as (se incluyen en cada p\00E1gina)'),
'var WA = {',
'  api: function (metodo, ruta, params) {',
'    var q = WA.q(params || {});',
'    return apex.server.process(''WA_API'', { x01: metodo, x02: ruta + (q ? ''?'' + q : '''') }, { dataType: ''json'' })',
'      .then(function (r) {',
'        if (!r || !r.status || r.status >= 400) {',
'          var d = r && r.body;',
'          d = d && (d.detail || d.mensaje || d.error) || d;',
'          if (Array.isArray(d)) {',
'            d = d.map(function (e) { return (e.loc || []).slice(-1)[0] + '': '' + e.msg; }).join(''; '');',
'          }',
'          throw new Error(typeof d === ''string'' ? d : JSON.stringify(d));',
'        }',
'        return r.body;',
'      });',
'  },',
'  datos: function (tipo) {',
'    return apex.server.process(''WA_DATOS'', { x01: tipo }, { dataType: ''json'' })',
'      .then(function (r) { return r.filas || []; });',
'  },',
'  q: function (o) {',
'    return Object.keys(o).filter(function (k) { return o[k] !== '''' && o[k] != null; })',
'      .map(function (k) { return k + ''='' + encodeURIComponent(o[k]); }).join(''&'');',
'  },',
'  e: function (s) { return apex.util.escapeHTML(s == null ? '''' : String(s)); },',
'  ok: function (m) { apex.message.clearErrors(); apex.message.showPageSuccess(m); },',
'  err: function (x) {',
'    apex.message.hidePageSuccess && apex.message.hidePageSuccess();',
'    apex.message.clearErrors();',
'    apex.message.showErrors([{ type: ''error'', location: ''page'', message: (x && x.message) || String(x), unsafe: false }]);',
'  },',
'  fecha: function (s) { return s ? String(s).replace(''T'', '' '').slice(0, 16) : ''''; },',
'  hoy: function () { var d = new Date(); d.setMinutes(d.getMinutes() - d.getTimezoneOffset()); return d.toISOString().slice(0, 10); },',
'  est: function (n) {',
'    n = Math.max(0, Math.min(5, Math.round(Number(n) || 0)));',
unistr('    return ''<span class="wa-est" title="'' + n + '' de 5">'' + ''\2605''.repeat(n) + ''<span class="wa-est0">'' + ''\2605''.repeat(5 - n) + ''</span></span>'';'),
'  },',
unistr('  num: function (n, d) { return n == null || isNaN(n) ? ''\2014'' : Number(n).toFixed(d == null ? 2 : d); },'),
'  chip: function (estado) { return ''<span class="wa-chip '' + WA.e(estado) + ''">'' + WA.e(estado) + ''</span>''; },',
'  tabla: function (cols, filas, vacio) {',
'    if (!filas || !filas.length) { return ''<div class="wa-vacio">'' + (vacio || ''Sin resultados.'') + ''</div>''; }',
'    return ''<div class="wa-scroll"><table class="wa-t"><thead><tr>'' +',
'      cols.map(function (c) { return ''<th>'' + c[0] + ''</th>''; }).join('''') + ''</tr></thead><tbody>'' +',
'      filas.map(function (f, i) { return ''<tr>'' + cols.map(function (c) { return ''<td>'' + c[1](f, i) + ''</td>''; }).join('''') + ''</tr>''; }).join('''') +',
'      ''</tbody></table></div>'';',
'  },',
'  barra: function (valor, max) {',
'    var p = max ? Math.round(100 * valor / max) : 0;',
'    return ''<div class="wa-barra"><div style="width: '' + p + ''%"></div></div>'';',
'  },',
unistr('  cargando: function (sel) { $(sel).html(''<div class="wa-vacio">Cargando\2026 (si la API estaba dormida puede tardar ~1 min)</div>''); },'),
'  ocupado: function (btn, promesa) {',
'    var $b = $(btn).prop(''disabled'', true);',
'    return promesa.then(function (r) { $b.prop(''disabled'', false); return r; },',
'                        function (e) { $b.prop(''disabled'', false); throw e; });',
'  },',
'  nombres: {},',
'  cargarNombres: function () {',
'    return WA.datos(''NOMBRES'').then(function (f) { f.forEach(function (x) { WA.nombres[x.documento] = x.nombre; }); });',
'  },',
'  nombre: function (doc) { return WA.e(WA.nombres[doc] || doc) + ''<div class="wa-sub">'' + WA.e(doc) + ''</div>''; }',
'};',
'',
unistr('// P\00E1gina 56 - Tablero de reputaci\00F3n del pasajero (RFA2)'),
'function kpi(titulo, valor) { return ''<div class="wa-kpi"><span>'' + titulo + ''</span><b>'' + valor + ''</b></div>''; }',
'',
'function ver() {',
'  var desde = $(''#wa-desde'').val(), hasta = $(''#wa-hasta'').val();',
'  if (!desde || !hasta) { WA.err(''Indique las dos fechas.''); return; }',
'  if (desde > hasta) { WA.err(''La fecha inicial no puede ser posterior a la final.''); return; }',
'  WA.cargando(''#wa-escritas'');',
'  $(''#wa-recibidas'').html('''');',
'  WA.ocupado(''#wa-ver'', WA.api(''GET'', ''/mongodb/consultas/rfa2'', { documento_pasajero: ''MIDOC'', fecha_inicio: desde, fecha_fin: hasta }))',
'    .then(function (r) {',
'      var e = (r.resenasEscritas || [])[0] || {};',
'      var c = (r.calificacionesRecibidas || [])[0] || {};',
'      $(''#wa-escritas'').html(',
unistr('        kpi(''Rese\00F1as escritas'', e.totalEscritas || 0) +'),
unistr('        kpi(''Calificaci\00F3n promedio otorgada'', e.totalEscritas ? WA.num(e.promedioDado) + '' '' + WA.est(e.promedioDado) : ''\2014'') +'),
'        kpi(''Con respuesta del conductor'', (e.conRespuesta || 0) + '' ('' + WA.num(e.porcentajeConRespuesta || 0, 1) + '' %)'') +',
unistr('        kpi(''P\00FAblicas'', e.publicas || 0) +'),
unistr('        kpi(''Eliminadas por m\00ED'', e.eliminadasPorElPasajero || 0) +'),
'        kpi(''Eliminadas por el conductor'', e.eliminadasPorElConductor || 0));',
'      $(''#wa-recibidas'').html(',
'        kpi(''Calificaciones recibidas'', c.totalRecibidas || 0) +',
unistr('        kpi(''Calificaci\00F3n promedio recibida'', c.totalRecibidas ? WA.num(c.promedioRecibido) + '' '' + WA.est(c.promedioRecibido) : ''\2014'') +'),
'        kpi(''Con comentario'', c.conComentario || 0));',
'    }).catch(function (x) { $(''#wa-escritas'').html(''''); WA.err(x); });',
'}',
'',
'function init() {',
'  var hoy = WA.hoy();',
'  $(''#wa-desde'').val(hoy.slice(0, 4) + ''-01-01'');',
'  $(''#wa-hasta'').val(hoy);',
'  $(''#wa-ver'').on(''click'', ver);',
'  ver();',
'}'))
,p_javascript_code_onload=>'init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.wa-form { display: flex; flex-wrap: wrap; gap: .75rem; align-items: flex-end; margin-bottom: 1rem; }',
'.wa-form label { display: flex; flex-direction: column; gap: .25rem; font-size: .8125rem; font-weight: 600; }',
'.wa-form select, .wa-form input, .wa-form textarea { padding: .4rem .5rem; min-width: 10rem; font: inherit; font-weight: 400;',
'  border: 1px solid var(--ut-field-border-color, #c7c7c7); border-radius: .25rem; background: var(--ut-field-background-color, #fff); color: inherit; }',
'.wa-form textarea { min-width: 22rem; min-height: 4rem; }',
'.wa-form .wa-ancho { flex: 1 1 22rem; }',
'.wa-form .wa-ancho textarea, .wa-form .wa-ancho select { width: 100%; }',
'.wa-scroll { overflow-x: auto; }',
'.wa-t { width: 100%; border-collapse: collapse; font-size: .875rem; }',
'.wa-t th { text-align: left; padding: .5rem; border-bottom: 2px solid var(--ut-component-border-color, #ddd); white-space: nowrap; }',
'.wa-t td { padding: .5rem; border-bottom: 1px solid var(--ut-component-border-color, #eee); vertical-align: top; }',
'.wa-t td .t-Button { margin: 0 .25rem .25rem 0; }',
'.wa-sub { font-size: .75rem; opacity: .65; }',
'.wa-est { color: #e8a317; letter-spacing: 1px; white-space: nowrap; }',
'.wa-est0 { color: #c9c9c9; }',
'.wa-vacio { padding: 1rem; opacity: .7; }',
'.wa-chip { display: inline-block; padding: .05rem .5rem; border-radius: 1rem; font-size: .75rem; background: #e3edf9; color: #1d4f91; }',
'.wa-chip.eliminada { background: #fde2e2; color: #9b1c1c; }',
'.wa-chip.destacada { background: #fff1c2; color: #7a5600; }',
'.wa-resp { margin-top: .35rem; padding: .25rem .5rem; border-left: 3px solid #0572ce; font-size: .8125rem; }',
'.wa-kpis { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: .75rem; margin-bottom: 1rem; }',
'.wa-kpi { padding: .75rem 1rem; border: 1px solid var(--ut-component-border-color, #ddd); border-radius: .5rem; }',
'.wa-kpi span { font-size: .8125rem; opacity: .75; }',
'.wa-kpi b { display: block; font-size: 1.6rem; line-height: 1.3; }',
'.wa-barra { min-width: 8rem; height: .6rem; background: rgba(127,127,127,.15); border-radius: .3rem; overflow: hidden; }',
'.wa-barra div { height: 100%; background: #0572ce; }',
'.wa-panel { padding: 1rem; margin: 0 0 1rem; border: 1px solid #0572ce; border-radius: .5rem; }',
'.wa-pager { display: flex; gap: .5rem; align-items: center; margin-top: .75rem; }',
'.wa-resumen { margin-bottom: .75rem; font-size: .9375rem; }',
'.wa-seccion { margin: 1.25rem 0 .5rem; font-size: 1rem; font-weight: 600; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7883156033642353053)
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7319202612010015)
,p_plug_name=>unistr('Reputaci\00F3n del pasajero')
,p_static_id=>unistr('reputaci\00F3n-del-pasajero')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="wa-form">',
'  <label>Desde <input type="date" id="wa-desde"></label>',
'  <label>Hasta <input type="date" id="wa-hasta"></label>',
'  <button type="button" id="wa-ver" class="t-Button t-Button--hot">Actualizar</button>',
'</div>',
unistr('<div class="wa-seccion">Rese\00F1as que he escrito</div>'),
'<div id="wa-escritas" class="wa-kpis"></div>',
'<div class="wa-seccion">Calificaciones que he recibido de los conductores</div>',
'<div id="wa-recibidas" class="wa-kpis"></div>'))
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Wheels Alpes - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_last_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(6988609288881262466)
,p_plug_name=>unistr('\00BFNo tienes cuenta?')
,p_static_id=>'no-tienes-cuenta'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('<p><a href="f?p=&APP_ID.:20:&APP_SESSION.">Crear cuenta de conductor o pasajero</a></p><p><a href="f?p=&APP_ID.:10:&APP_SESSION.">Buscar viajes sin iniciar sesi\00F3n</a></p>')
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7884192306597941504)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7884193979925941539)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7884192306597941504)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7884193282473941538)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7884192306597941504)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7884193664410941539)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7884192306597941504)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7884192831769941538)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7884192306597941504)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7884198045834941543)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7884198045834941543
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7884197679866941543)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7884197679866941543
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7884194364432941540)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7884194364432941540
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7884195324568941541)
,p_page_process_id=>wwv_flow_imp.id(7884194364432941540)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7884195820522941541)
,p_page_process_id=>wwv_flow_imp.id(7884194364432941540)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7884194804101941540)
,p_page_process_id=>wwv_flow_imp.id(7884194364432941540)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7884196214890941542)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7884196214890941542
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7884197234192941542)
,p_page_process_id=>wwv_flow_imp.id(7884196214890941542)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7884196730740941542)
,p_page_process_id=>wwv_flow_imp.id(7884196214890941542)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261026035810Z')
,p_updated_on=>wwv_flow_imp.dz('20261026035810Z')
,p_created_by=>'D.LASTREO'
,p_updated_by=>'D.LASTREO'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
