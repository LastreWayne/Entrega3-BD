-- Wheels Alpes - Entrega 3: puente APEX <-> API de reseñas (MongoDB en Render)
-- Ejecutar en SQL Workshop > SQL Commands del workspace (esquema WKSP_ENTREGA2FBD).
--
-- La API no expone CORS, por eso APEX no la llama desde el navegador sino desde
-- el servidor (apex_web_service). Las páginas usan dos procesos On-Demand:
--   WA_API   -> wa_pkg.api   : reenvía GET/POST a /mongodb/... y devuelve {status, body}
--   WA_DATOS -> wa_pkg.datos : listas que salen de Oracle (viajes, pasajeros, conductores...)
-- El texto MIDOC en la ruta se reemplaza en el servidor por el documento del usuario
-- en sesión, así el navegador no decide en nombre de quién se escribe.

create or replace package wa_pkg as
    c_base constant varchar2(200) := 'https://wheels-alpes-api.onrender.com';
    function mi_doc return varchar2;
    procedure api;
    procedure datos;
end wa_pkg;
/

create or replace package body wa_pkg as

    function mi_doc return varchar2 is
        v_doc app_usuario.documento%type;
    begin
        select documento into v_doc
          from app_usuario
         where username = upper(v('APP_USER'));
        return v_doc;
    exception
        when no_data_found then return null;
    end mi_doc;

    procedure imprimir(p_clob clob) is
        v_pos pls_integer := 1;
        v_len pls_integer := nvl(dbms_lob.getlength(p_clob), 0);
    begin
        while v_pos <= v_len loop
            htp.prn(dbms_lob.substr(p_clob, 4000, v_pos));
            v_pos := v_pos + 4000;
        end loop;
    end imprimir;

    procedure api is
        v_metodo varchar2(10)   := upper(apex_application.g_x01);
        v_ruta   varchar2(4000) := apex_application.g_x02;
        v_doc    varchar2(50)   := mi_doc;
        v_resp   clob;
    begin
        if v_metodo not in ('GET', 'POST') or v_ruta not like '/mongodb/%' then
            htp.prn('{"status":400,"body":{"detail":"Ruta no permitida"}}');
            return;
        end if;
        if instr(v_ruta, 'MIDOC') > 0 and v_doc is null then
            htp.prn('{"status":403,"body":{"detail":"El usuario no tiene documento asociado"}}');
            return;
        end if;
        v_ruta := replace(v_ruta, 'MIDOC', v_doc);

        apex_web_service.g_request_headers.delete;
        v_resp := apex_web_service.make_rest_request(
                      p_url              => c_base || v_ruta,
                      p_http_method      => v_metodo,
                      p_transfer_timeout => 90);

        htp.prn('{"status":' || nvl(apex_web_service.g_status_code, 0) || ',"body":');
        if substr(ltrim(dbms_lob.substr(v_resp, 20, 1)), 1, 1) in ('{', '[') then
            imprimir(v_resp);
        else
            htp.prn(apex_json.stringify(nvl(dbms_lob.substr(v_resp, 1000, 1), 'Sin respuesta de la API')));
        end if;
        htp.prn('}');
    exception
        when others then
            htp.prn('{"status":502,"body":{"detail":' || apex_json.stringify('No se pudo contactar la API: ' || sqlerrm) || '}}');
    end api;

    procedure datos is
        v_doc varchar2(50) := mi_doc;
        c     sys_refcursor;
    begin
        case apex_application.g_x01
        -- RF1: viajes completados en los que el usuario fue pasajero aceptado
        when 'VIAJES_PASAJERO' then
            open c for
                select v.id_viaje "id_viaje",
                       to_char(v.fecha_hora_salida, 'YYYY-MM-DD HH24:MI') "fecha",
                       v.ruta_general "ruta",
                       ve.documento "conductor_documento",
                       e.nombre || ' ' || e.apellido "conductor_nombre"
                  from solicitud s
                  join viaje v      on v.id_viaje = s.id_viaje
                  join vehiculo ve  on ve.placa = v.placa
                  join estudiante e on e.documento = ve.documento
                 where s.documento = v_doc
                   and s.estado_solicitud = 'aceptada'
                   and v.estado = 'completado'
                 order by v.fecha_hora_salida desc;
        -- RF6: pasajeros aceptados en los viajes completados del conductor
        when 'PASAJEROS_CONDUCTOR' then
            open c for
                select v.id_viaje "id_viaje",
                       to_char(v.fecha_hora_salida, 'YYYY-MM-DD HH24:MI') "fecha",
                       s.documento "pasajero_documento",
                       e.nombre || ' ' || e.apellido "pasajero_nombre"
                  from viaje v
                  join vehiculo ve  on ve.placa = v.placa
                  join solicitud s  on s.id_viaje = v.id_viaje and s.estado_solicitud = 'aceptada'
                  join estudiante e on e.documento = s.documento
                 where ve.documento = v_doc
                   and v.estado = 'completado'
                 order by v.fecha_hora_salida desc, e.nombre;
        when 'CONDUCTORES' then
            open c for
                select c.documento "documento", e.nombre || ' ' || e.apellido "nombre"
                  from conductor c
                  join estudiante e on e.documento = c.documento
                 order by 2;
        when 'NOMBRES' then
            open c for
                select documento "documento", nombre || ' ' || apellido "nombre"
                  from estudiante;
        when 'UNIVERSIDADES' then
            open c for select nombre_universidad "nombre" from universidad order by 1;
        when 'LOCALIDADES' then
            open c for select localidad "nombre" from localidad order by 1;
        else
            open c for select 1 "x" from dual where 1 = 0;
        end case;

        apex_json.open_object;
        apex_json.write('doc', v_doc);
        apex_json.write('filas', c);
        apex_json.close_object;
    end datos;

end wa_pkg;
/
