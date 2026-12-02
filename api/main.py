"""API REST de Wheels Alpes (Entrega 3) - modulo de resenas y calificaciones en MongoDB.

APEX consume esta API via fetch (JS); la API habla con MongoDB.
Variables de entorno:
    MONGO_URI  cadena de conexion (nunca en el codigo)
    MONGO_DB   nombre de la base de datos asignada

Las resenas y calificaciones se identifican por la llave natural
(id_viaje, pasajero_documento), garantizada por los indices unicos de Mongo.
"""
from datetime import date, datetime, time, timedelta, timezone
import os
from typing import Optional

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pymongo import MongoClient
from pymongo.errors import DuplicateKeyError, PyMongoError, WriteError

app = FastAPI(title="Wheels Alpes - Resenas API")

# Configuración de CORS para permitir peticiones desde cualquier cliente (APEX)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"]
)

# ==========================================
# Configuración de Base de Datos
# ==========================================
client = MongoClient(os.environ["MONGO_URI"], serverSelectionTimeoutMS=5000, tz_aware=True)
db = client[os.environ.get("MONGO_DB", "wheels_alpes")]

ESTADOS_PUBLICOS = ["publicada", "destacada"]
TZ = "America/Bogota"                       # meses/años se agrupan en hora de Colombia
TZ_BOGOTA = timezone(timedelta(hours=-5))   # Colombia no tiene horario de verano


# ==========================================
# Funciones auxiliares
# ==========================================

def ahora():
    """Fecha actual como datetime (el validador exige tipo date, no string)."""
    return datetime.now(timezone.utc)


def validar_calificacion(valor):
    """Convierte la calificación a int (APEX la envía como texto) y valida 1..5."""
    try:
        valor = int(valor)
    except (TypeError, ValueError):
        raise HTTPException(status_code=400, detail="La calificación debe ser un número entero.")
    if valor < 1 or valor > 5:
        raise HTTPException(status_code=400, detail="La calificación debe estar entre 1 y 5 estrellas.")
    return valor


def validar_participacion(id_viaje, conductor_documento, pasajero_documento):
    """RF1/RF6: el viaje debe estar completado y ambos deben haber participado."""
    viaje = db["viajes_ref"].find_one({"id_viaje": id_viaje})
    if viaje is None:
        raise HTTPException(status_code=404, detail="El recorrido no existe o no está completado.")
    if viaje["conductor_documento"] != conductor_documento:
        raise HTTPException(status_code=403, detail="El conductor no corresponde a ese recorrido.")
    if pasajero_documento not in viaje["participantes"]:
        raise HTTPException(status_code=403, detail="El pasajero no participó en ese recorrido.")


def buscar_resena(id_viaje, pasajero_documento):
    """Retorna la reseña identificada por (id_viaje, pasajero) o lanza 404."""
    resena = db["resenas_conductor"].find_one(
        {"id_viaje": id_viaje, "pasajero_documento": pasajero_documento}
    )
    if resena is None:
        raise HTTPException(status_code=404, detail="La reseña no existe.")
    return resena


def insertar(coleccion, documento, msg_duplicado):
    """Inserta traduciendo los errores de Mongo a respuestas HTTP legibles en APEX."""
    # Verificación explícita (RF1/RF6); el índice único de 01_crear_colecciones.js lo
    # garantiza además a nivel de BD, incluso ante dos peticiones simultáneas.
    llave = {"id_viaje": documento["id_viaje"], "pasajero_documento": documento["pasajero_documento"]}
    if db[coleccion].find_one(llave) is not None:
        raise HTTPException(status_code=409, detail=msg_duplicado)
    try:
        db[coleccion].insert_one(documento)
    except DuplicateKeyError:
        raise HTTPException(status_code=409, detail=msg_duplicado)
    except WriteError as e:
        raise HTTPException(status_code=400, detail=f"Documento inválido: {e}")


def rango_fechas(desde, hasta):
    """Convierte fechas 'YYYY-MM-DD' (hora Colombia) en un filtro Mongo; hasta es inclusivo.
    Sin desde/hasta retorna un rango abierto (todo el historial)."""
    filtro = {}
    if desde:
        filtro["$gte"] = datetime.combine(desde, time.min, tzinfo=TZ_BOGOTA)
    if hasta:
        filtro["$lt"] = datetime.combine(hasta + timedelta(days=1), time.min, tzinfo=TZ_BOGOTA)
    if desde and hasta and desde > hasta:
        raise HTTPException(status_code=400, detail="La fecha 'desde' no puede ser posterior a 'hasta'.")
    return filtro


def match_con_fecha(base, campo, filtro_fecha):
    """Agrega el filtro de fechas a un $match solo si se envió algún límite."""
    if filtro_fecha:
        base[campo] = filtro_fecha
    return base


def lookup_usuario(campo_local, alias):
    """Etapas para traer nombre completo desde usuarios_ref (copia de Oracle)."""
    return [
        {"$lookup": {
            "from": "usuarios_ref",
            "localField": campo_local,
            "foreignField": "documento",
            "as": alias
        }},
        {"$addFields": {alias: {"$arrayElemAt": [f"${alias}", 0]}}},
        {"$addFields": {alias: {"$concat": [
            {"$ifNull": [f"${alias}.nombre", ""]}, " ",
            {"$ifNull": [f"${alias}.apellido", ""]}
        ]}}},
    ]


# ==========================================
# Endpoints
# ==========================================

@app.get("/")
def inicio():
    """Endpoint de verificación de estado (incluye ping a Mongo)."""
    try:
        client.admin.command("ping")
    except PyMongoError as e:
        raise HTTPException(status_code=503, detail=f"MongoDB no disponible: {e}")
    return {"estado": "API funcionando correctamente", "mongo": "ok", "db": db.name}


# ------------------------------------------
# Pasajero
# ------------------------------------------

@app.get('/pasajeros/{pasajero_documento}/viajes-por-resenar')
def get_viajes_por_resenar(pasajero_documento: int):
    """Apoyo RF1: viajes completados del pasajero que aún no ha reseñado (para el select de APEX)."""
    ya_resenados = db["resenas_conductor"].distinct(
        "id_viaje", {"pasajero_documento": pasajero_documento}
    )
    pipeline = [
        {"$match": {"participantes": pasajero_documento, "id_viaje": {"$nin": ya_resenados}}},
        *lookup_usuario("conductor_documento", "conductor_nombre"),
        {"$sort": {"fecha_completado": -1}},
        {"$project": {"_id": 0, "id_viaje": 1, "conductor_documento": 1,
                      "conductor_nombre": 1, "placa": 1, "fecha_completado": 1}}
    ]
    return list(db["viajes_ref"].aggregate(pipeline))


@app.post('/resenas')
def post_resena(datos: dict):
    """RF1: crea la reseña de un pasajero a un conductor."""
    id_viaje = int(datos["id_viaje"])
    pasajero = int(datos["pasajero_documento"])
    conductor = int(datos["conductor_documento"])
    comentario = str(datos.get("comentario", "")).strip()
    if not comentario:
        raise HTTPException(status_code=400, detail="El comentario no puede estar vacío.")

    validar_participacion(id_viaje, conductor, pasajero)

    fecha = ahora()
    resena = {
        "id_viaje": id_viaje,
        "pasajero_documento": pasajero,
        "conductor_documento": conductor,
        "calificacion": validar_calificacion(datos.get("calificacion")),
        "comentario": comentario,
        "fecha_creacion": fecha,
        "fecha_actualizacion": fecha,
        "estado": "publicada",
        "utilidad": 0
    }
    insertar("resenas_conductor", resena, "Ya reseñaste este recorrido.")
    return {'mensaje': 'Reseña guardada'}


@app.put('/resenas/{id_viaje}/{pasajero_documento}')
def put_resena(id_viaje: int, pasajero_documento: int, datos: dict):
    """RF2: el pasajero edita texto y calificación mientras la reseña no esté eliminada."""
    resena = buscar_resena(id_viaje, pasajero_documento)
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=409, detail="La reseña fue eliminada y ya no se puede editar.")

    cambios = {"fecha_actualizacion": ahora()}
    if "calificacion" in datos:
        cambios["calificacion"] = validar_calificacion(datos["calificacion"])
    if "comentario" in datos:
        comentario = str(datos["comentario"]).strip()
        if not comentario:
            raise HTTPException(status_code=400, detail="El comentario no puede estar vacío.")
        cambios["comentario"] = comentario

    db["resenas_conductor"].update_one({"_id": resena["_id"]}, {"$set": cambios})
    return {'mensaje': 'Reseña actualizada'}


@app.delete('/resenas/{id_viaje}/{pasajero_documento}')
def delete_resena_pasajero(id_viaje: int, pasajero_documento: int):
    """RF3: el pasajero elimina su reseña (borrado lógico: sale del perfil público)."""
    resena = buscar_resena(id_viaje, pasajero_documento)
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=409, detail="La reseña ya estaba eliminada.")

    fecha = ahora()
    db["resenas_conductor"].update_one({"_id": resena["_id"]}, {"$set": {
        "estado": "eliminada",
        "fecha_actualizacion": fecha,
        "eliminacion": {"por": "pasajero", "fecha": fecha}
    }})
    return {'mensaje': 'Reseña eliminada'}


@app.get('/pasajeros/{pasajero_documento}/resenas')
def get_resenas_pasajero(pasajero_documento: int):
    """RF5: historial de reseñas escritas por el pasajero, con estado y si tuvo respuesta."""
    pipeline = [
        {"$match": {"pasajero_documento": pasajero_documento}},
        *lookup_usuario("conductor_documento", "conductor_nombre"),
        {"$sort": {"fecha_creacion": -1}},
        {"$project": {"_id": 0}}
    ]
    resenas = list(db["resenas_conductor"].aggregate(pipeline))
    for r in resenas:
        r["tiene_respuesta"] = "respuesta_conductor" in r
    return resenas


@app.get('/pasajeros/{pasajero_documento}/calificaciones')
def get_calificaciones_pasajero(pasajero_documento: int):
    """RF6 (perfil público del pasajero): calificaciones recibidas de los conductores."""
    pipeline = [
        {"$match": {"pasajero_documento": pasajero_documento}},
        *lookup_usuario("conductor_documento", "conductor_nombre"),
        {"$sort": {"fecha_creacion": -1}},
        {"$project": {"_id": 0}}
    ]
    return list(db["calificaciones_pasajero"].aggregate(pipeline))


# ------------------------------------------
# Público
# ------------------------------------------

@app.get('/conductores/{conductor_documento}/resenas')
def get_resenas_conductor(conductor_documento: int, orden: str = "fecha",
                          pagina: int = 1, tam: int = 5):
    """RF4: reseñas publicadas de un conductor, ordenadas por fecha o utilidad, paginadas."""
    if orden not in ("fecha", "utilidad"):
        raise HTTPException(status_code=400, detail="orden debe ser 'fecha' o 'utilidad'.")
    pagina = max(pagina, 1)
    tam = min(max(tam, 1), 50)
    filtro = {"conductor_documento": conductor_documento, "estado": {"$in": ESTADOS_PUBLICOS}}
    orden_mongo = ({"fecha_creacion": -1} if orden == "fecha"
                   else {"utilidad": -1, "fecha_creacion": -1})

    pipeline = [
        {"$match": filtro},
        {"$sort": orden_mongo},
        {"$skip": (pagina - 1) * tam},
        {"$limit": tam},
        *lookup_usuario("pasajero_documento", "pasajero_nombre"),
        {"$project": {"_id": 0, "id_viaje": 1, "pasajero_documento": 1, "pasajero_nombre": 1,
                      "fecha_creacion": 1, "calificacion": 1, "comentario": 1,
                      "utilidad": 1, "estado": 1, "respuesta_conductor": 1}}
    ]
    total = db["resenas_conductor"].count_documents(filtro)
    return {
        "total": total,
        "pagina": pagina,
        "paginas": (total + tam - 1) // tam,
        "resenas": list(db["resenas_conductor"].aggregate(pipeline))
    }


@app.post('/resenas/{id_viaje}/{pasajero_documento}/util')
def post_resena_util(id_viaje: int, pasajero_documento: int):
    """Apoyo RF4: marca una reseña como útil (alimenta el orden por utilidad)."""
    resultado = db["resenas_conductor"].update_one(
        {"id_viaje": id_viaje, "pasajero_documento": pasajero_documento,
         "estado": {"$in": ESTADOS_PUBLICOS}},
        {"$inc": {"utilidad": 1}}
    )
    if resultado.matched_count == 0:
        raise HTTPException(status_code=404, detail="La reseña no existe o no está publicada.")
    return {'mensaje': 'Gracias por tu voto'}


# ------------------------------------------
# Conductor
# ------------------------------------------

@app.get('/conductores/{conductor_documento}/pasajeros-por-calificar')
def get_pasajeros_por_calificar(conductor_documento: int):
    """Apoyo RF6: pares (viaje, pasajero) completados que el conductor aún no ha calificado."""
    ya_calificados = {
        (c["id_viaje"], c["pasajero_documento"])
        for c in db["calificaciones_pasajero"].find(
            {"conductor_documento": conductor_documento},
            {"_id": 0, "id_viaje": 1, "pasajero_documento": 1}
        )
    }
    pipeline = [
        {"$match": {"conductor_documento": conductor_documento}},
        {"$unwind": "$participantes"},
        {"$addFields": {"pasajero_documento": "$participantes"}},
        *lookup_usuario("pasajero_documento", "pasajero_nombre"),
        {"$sort": {"fecha_completado": -1}},
        {"$project": {"_id": 0, "id_viaje": 1, "pasajero_documento": 1,
                      "pasajero_nombre": 1, "fecha_completado": 1}}
    ]
    return [p for p in db["viajes_ref"].aggregate(pipeline)
            if (p["id_viaje"], p["pasajero_documento"]) not in ya_calificados]


@app.post('/calificaciones')
def post_calificacion(datos: dict):
    """RF6: el conductor califica a un pasajero de un recorrido completado (comentario opcional)."""
    id_viaje = int(datos["id_viaje"])
    conductor = int(datos["conductor_documento"])
    pasajero = int(datos["pasajero_documento"])

    validar_participacion(id_viaje, conductor, pasajero)

    fecha = ahora()
    calificacion = {
        "id_viaje": id_viaje,
        "conductor_documento": conductor,
        "pasajero_documento": pasajero,
        "calificacion": validar_calificacion(datos.get("calificacion")),
        "fecha_creacion": fecha,
        "fecha_actualizacion": fecha
    }
    comentario = str(datos.get("comentario") or "").strip()
    if comentario:
        calificacion["comentario"] = comentario

    insertar("calificaciones_pasajero", calificacion,
             "Ya calificaste a este pasajero en este recorrido.")
    return {'mensaje': 'Calificación guardada'}


@app.put('/resenas/{id_viaje}/{pasajero_documento}/respuesta')
def put_respuesta(id_viaje: int, pasajero_documento: int, datos: dict):
    """RF7: el conductor agrega o edita la respuesta pública a una reseña recibida."""
    resena = buscar_resena(id_viaje, pasajero_documento)
    if resena["conductor_documento"] != int(datos["conductor_documento"]):
        raise HTTPException(status_code=403, detail="Solo el conductor reseñado puede responder.")
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=409, detail="No se puede responder una reseña eliminada.")
    texto = str(datos.get("texto", "")).strip()
    if not texto:
        raise HTTPException(status_code=400, detail="La respuesta no puede estar vacía.")

    fecha = ahora()
    anterior = resena.get("respuesta_conductor")
    respuesta = {
        "texto": texto,
        "fecha_creacion": anterior["fecha_creacion"] if anterior else fecha,
        "fecha_actualizacion": fecha
    }
    db["resenas_conductor"].update_one({"_id": resena["_id"]},
                                       {"$set": {"respuesta_conductor": respuesta}})
    return {'mensaje': 'Respuesta guardada' if not anterior else 'Respuesta actualizada'}


@app.delete('/resenas/{id_viaje}/{pasajero_documento}/conductor')
def delete_resena_conductor(id_viaje: int, pasajero_documento: int,
                            conductor_documento: int, motivo: str = ""):
    """RF8: el conductor elimina una reseña de su perfil; queda registrada con marca de tiempo."""
    resena = buscar_resena(id_viaje, pasajero_documento)
    if resena["conductor_documento"] != conductor_documento:
        raise HTTPException(status_code=403, detail="Solo el conductor reseñado puede eliminarla.")
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=409, detail="La reseña ya estaba eliminada.")

    fecha = ahora()
    eliminacion = {"por": "conductor", "fecha": fecha}
    if motivo.strip():
        eliminacion["motivo"] = motivo.strip()
    db["resenas_conductor"].update_one({"_id": resena["_id"]}, {"$set": {
        "estado": "eliminada",
        "fecha_actualizacion": fecha,
        "eliminacion": eliminacion
    }})
    return {'mensaje': 'Reseña eliminada del perfil'}


@app.put('/resenas/{id_viaje}/{pasajero_documento}/destacar')
def put_destacar(id_viaje: int, pasajero_documento: int, datos: dict):
    """Apoyo RF9: el conductor marca/desmarca una reseña como destacada."""
    resena = buscar_resena(id_viaje, pasajero_documento)
    if resena["conductor_documento"] != int(datos["conductor_documento"]):
        raise HTTPException(status_code=403, detail="Solo el conductor reseñado puede destacarla.")
    if resena["estado"] == "eliminada":
        raise HTTPException(status_code=409, detail="No se puede destacar una reseña eliminada.")
    nuevo = "publicada" if resena["estado"] == "destacada" else "destacada"
    db["resenas_conductor"].update_one({"_id": resena["_id"]}, {"$set": {"estado": nuevo}})
    return {'mensaje': f'Reseña ahora {nuevo}'}


@app.get('/conductores/{conductor_documento}/resenas-recibidas')
def get_resenas_recibidas(conductor_documento: int, orden: str = "fecha"):
    """RF9: todas las reseñas recibidas por el conductor (cualquier estado) y si respondió."""
    if orden not in ("fecha", "calificacion"):
        raise HTTPException(status_code=400, detail="orden debe ser 'fecha' o 'calificacion'.")
    orden_mongo = ({"fecha_creacion": -1} if orden == "fecha"
                   else {"calificacion": -1, "fecha_creacion": -1})
    pipeline = [
        {"$match": {"conductor_documento": conductor_documento}},
        *lookup_usuario("pasajero_documento", "pasajero_nombre"),
        {"$sort": orden_mongo},
        {"$project": {"_id": 0}}
    ]
    resenas = list(db["resenas_conductor"].aggregate(pipeline))
    for r in resenas:
        r["respondio"] = "respuesta_conductor" in r
    return resenas


# ------------------------------------------
# Consultas (RFC) - mismos pipelines de mongo/aggregations/*.js, parametrizados
# ------------------------------------------

@app.get('/consultas/zonas')
def get_zonas():
    """Apoyo RFC1/RFC3: zonas tarifarias existentes (para el select de APEX)."""
    return sorted(db["usuarios_ref"].distinct("zona_tarifaria_origen", {"rol": "CONDUCTOR"}))


@app.get('/consultas/top-conductores')
def get_top_conductores(desde: Optional[date] = None, hasta: Optional[date] = None,
                        zona: Optional[str] = None):
    """RFC1: 10 conductores con mejor calificación promedio en el período (filtro opcional por zona)."""
    rango = rango_fechas(desde, hasta)
    filtro_conductor = {"rol": "CONDUCTOR"}
    if zona:
        filtro_conductor["zona_tarifaria_origen"] = zona

    pipeline = [
        {"$match": filtro_conductor},
        {"$lookup": {
            "from": "resenas_conductor",
            "let": {"doc_conductor": "$documento"},
            "pipeline": [{"$match": match_con_fecha({
                "$expr": {"$eq": ["$conductor_documento", "$$doc_conductor"]},
                "estado": {"$in": ESTADOS_PUBLICOS}
            }, "fecha_creacion", rango)}],
            "as": "resenas_periodo"
        }},
        {"$match": {"resenas_periodo.0": {"$exists": True}}},
        {"$lookup": {
            "from": "viajes_ref",
            "let": {"doc_conductor": "$documento"},
            "pipeline": [{"$match": match_con_fecha({
                "$expr": {"$eq": ["$conductor_documento", "$$doc_conductor"]}
            }, "fecha_completado", rango)}],
            "as": "viajes_periodo"
        }},
        {"$project": {
            "_id": 0,
            "conductor_documento": "$documento",
            "nombre_conductor": {"$concat": ["$nombre", " ", "$apellido"]},
            "zona_tarifaria_origen": 1,
            "calificacion_promedio": {"$round": [{"$avg": "$resenas_periodo.calificacion"}, 2]},
            "total_resenas": {"$size": "$resenas_periodo"},
            "viajes_completados": {"$size": "$viajes_periodo"}
        }},
        {"$sort": {"calificacion_promedio": -1, "total_resenas": -1}},
        {"$limit": 10}
    ]
    return list(db["usuarios_ref"].aggregate(pipeline))


@app.get('/consultas/evolucion/{conductor_documento}')
def get_evolucion_conductor(conductor_documento: int, anio: int):
    """RFC2: calificación promedio mes a mes de un conductor durante un año."""
    desde = datetime(anio, 1, 1, tzinfo=TZ_BOGOTA)
    hasta = datetime(anio + 1, 1, 1, tzinfo=TZ_BOGOTA)
    pipeline = [
        {"$match": {
            "conductor_documento": conductor_documento,
            "estado": {"$in": ESTADOS_PUBLICOS},
            "fecha_creacion": {"$gte": desde, "$lt": hasta}
        }},
        {"$group": {
            "_id": {
                "anio": {"$year": {"date": "$fecha_creacion", "timezone": TZ}},
                "mes": {"$month": {"date": "$fecha_creacion", "timezone": TZ}}
            },
            "calificacion_promedio": {"$avg": "$calificacion"},
            "total_resenas": {"$sum": 1}
        }},
        {"$project": {
            "_id": 0,
            "anio": "$_id.anio",
            "mes": "$_id.mes",
            "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
            "total_resenas": 1
        }},
        {"$sort": {"anio": 1, "mes": 1}}
    ]
    return list(db["resenas_conductor"].aggregate(pipeline))


@app.get('/consultas/universidad')
def get_comparativo_universidad(universidad: str):
    """RFC3: conductores de una universidad vs. el promedio de su zona (calculado con toda la zona)."""
    pipeline = [
        {"$match": {"rol": "CONDUCTOR"}},
        {"$lookup": {
            "from": "resenas_conductor",
            "let": {"doc_conductor": "$documento"},
            "pipeline": [{"$match": {
                "$expr": {"$eq": ["$conductor_documento", "$$doc_conductor"]},
                "estado": {"$in": ESTADOS_PUBLICOS}
            }}],
            "as": "resenas"
        }},
        {"$project": {
            "_id": 0,
            "conductor_documento": "$documento",
            "nombre_conductor": {"$concat": ["$nombre", " ", "$apellido"]},
            "universidad": 1,
            "zona_tarifaria_origen": {"$ifNull": ["$zona_tarifaria_origen", "SIN_ZONA"]},
            "total_resenas": {"$size": "$resenas"},
            "calificacion_promedio": {"$cond": [
                {"$gt": [{"$size": "$resenas"}, 0]},
                {"$round": [{"$avg": "$resenas.calificacion"}, 2]},
                None
            ]},
            "resenas_respondidas": {"$size": {"$filter": {
                "input": "$resenas",
                "as": "r",
                "cond": {"$ne": [{"$ifNull": ["$$r.respuesta_conductor", None]}, None]}
            }}}
        }},
        {"$addFields": {"porcentaje_respuesta": {"$cond": [
            {"$gt": ["$total_resenas", 0]},
            {"$round": [{"$multiply": [{"$divide": ["$resenas_respondidas", "$total_resenas"]}, 100]}, 2]},
            0
        ]}}},
        {"$group": {
            "_id": "$zona_tarifaria_origen",
            "promedio_zonal": {"$avg": "$calificacion_promedio"},
            "conductores": {"$push": "$$ROOT"}
        }},
        {"$unwind": "$conductores"},
        {"$project": {
            "_id": 0,
            "conductor_documento": "$conductores.conductor_documento",
            "nombre_conductor": "$conductores.nombre_conductor",
            "universidad": "$conductores.universidad",
            "zona_tarifaria_origen": "$_id",
            "calificacion_promedio": "$conductores.calificacion_promedio",
            "promedio_zonal": {"$round": ["$promedio_zonal", 2]},
            "total_resenas": "$conductores.total_resenas",
            "porcentaje_respuesta": "$conductores.porcentaje_respuesta",
            "debajo_promedio_zonal": {"$cond": [
                {"$and": [
                    {"$ne": ["$conductores.calificacion_promedio", None]},
                    {"$ne": ["$promedio_zonal", None]},
                    {"$lt": ["$conductores.calificacion_promedio", {"$round": ["$promedio_zonal", 2]}]}
                ]},
                True,
                False
            ]}
        }},
        {"$match": {"universidad": universidad}},
        {"$sort": {"zona_tarifaria_origen": 1, "calificacion_promedio": -1}}
    ]
    return list(db["usuarios_ref"].aggregate(pipeline))


# ------------------------------------------
# Analítica (RFA)
# ------------------------------------------

@app.get('/tableros/conductor/{conductor_documento}')
def get_tablero_conductor(conductor_documento: int, desde: Optional[date] = None,
                          hasta: Optional[date] = None):
    """RFA1: indicadores de reputación del conductor + evolución mensual, filtrable por fechas."""
    rango = rango_fechas(desde, hasta)
    no_eliminada = {"$ne": ["$estado", "eliminada"]}
    pipeline = [
        {"$match": match_con_fecha({"conductor_documento": conductor_documento},
                                   "fecha_creacion", rango)},
        {"$facet": {
            "indicadores_generales": [
                {"$group": {
                    "_id": None,
                    "calificacion_promedio_general": {
                        "$avg": {"$cond": [no_eliminada, "$calificacion", None]}
                    },
                    "total_resenas_activas": {"$sum": {"$cond": [no_eliminada, 1, 0]}},
                    "total_resenas_respondidas": {"$sum": {"$cond": [
                        {"$and": [
                            no_eliminada,
                            {"$ne": [{"$ifNull": ["$respuesta_conductor", None]}, None]}
                        ]}, 1, 0
                    ]}},
                    "resenas_eliminadas": {"$sum": {"$cond": [{"$eq": ["$estado", "eliminada"]}, 1, 0]}}
                }},
                {"$project": {
                    "_id": 0,
                    "calificacion_promedio_general": {
                        "$round": [{"$ifNull": ["$calificacion_promedio_general", 0]}, 2]
                    },
                    "total_resenas_recibidas": "$total_resenas_activas",
                    "porcentaje_respondidas": {"$cond": [
                        {"$gt": ["$total_resenas_activas", 0]},
                        {"$round": [{"$multiply": [
                            {"$divide": ["$total_resenas_respondidas", "$total_resenas_activas"]}, 100
                        ]}, 2]},
                        0
                    ]},
                    "resenas_eliminadas": 1
                }}
            ],
            "evolucion_tiempo": [
                {"$match": {"estado": {"$ne": "eliminada"}}},
                {"$group": {
                    "_id": {
                        "anio": {"$year": {"date": "$fecha_creacion", "timezone": TZ}},
                        "mes": {"$month": {"date": "$fecha_creacion", "timezone": TZ}}
                    },
                    "calificacion_promedio": {"$avg": "$calificacion"},
                    "cantidad_resenas": {"$sum": 1}
                }},
                {"$project": {
                    "_id": 0,
                    "anio": "$_id.anio",
                    "mes": "$_id.mes",
                    "calificacion_promedio": {"$round": ["$calificacion_promedio", 2]},
                    "cantidad_resenas": 1
                }},
                {"$sort": {"anio": 1, "mes": 1}}
            ]
        }}
    ]
    resultado = list(db["resenas_conductor"].aggregate(pipeline))[0]
    # Sin reseñas en el rango, $facet deja el arreglo vacío: se devuelven ceros para APEX
    indicadores = (resultado["indicadores_generales"][0] if resultado["indicadores_generales"] else {
        "calificacion_promedio_general": 0, "total_resenas_recibidas": 0,
        "porcentaje_respondidas": 0, "resenas_eliminadas": 0
    })
    return {"indicadores": indicadores, "evolucion": resultado["evolucion_tiempo"]}


@app.get('/tableros/pasajero/{pasajero_documento}')
def get_tablero_pasajero(pasajero_documento: int, desde: Optional[date] = None,
                         hasta: Optional[date] = None):
    """RFA2: indicadores del pasajero en el módulo de reseñas, filtrable por fechas."""
    rango = rango_fechas(desde, hasta)
    pipeline = [
        {"$match": {"documento": pasajero_documento}},
        {"$lookup": {
            "from": "resenas_conductor",
            "let": {"doc_pasajero": "$documento"},
            "pipeline": [{"$match": match_con_fecha({
                "$expr": {"$eq": ["$pasajero_documento", "$$doc_pasajero"]}
            }, "fecha_creacion", rango)}],
            "as": "resenas_escritas"
        }},
        {"$lookup": {
            "from": "calificaciones_pasajero",
            "let": {"doc_pasajero": "$documento"},
            "pipeline": [{"$match": match_con_fecha({
                "$expr": {"$eq": ["$pasajero_documento", "$$doc_pasajero"]}
            }, "fecha_creacion", rango)}],
            "as": "calificaciones_recibidas"
        }},
        {"$project": {
            "_id": 0,
            "pasajero_documento": "$documento",
            "nombre_pasajero": {"$concat": ["$nombre", " ", "$apellido"]},
            "total_resenas_escritas": {"$size": "$resenas_escritas"},
            "calificacion_promedio_otorgada": {"$round": [{"$ifNull": [{"$avg": {"$map": {
                "input": {"$filter": {
                    "input": "$resenas_escritas",
                    "as": "r",
                    "cond": {"$ne": ["$$r.estado", "eliminada"]}
                }},
                "as": "r",
                "in": "$$r.calificacion"
            }}}, 0]}, 2]},
            "resenas_con_respuesta": {"$size": {"$filter": {
                "input": "$resenas_escritas",
                "as": "r",
                "cond": {"$ne": [{"$ifNull": ["$$r.respuesta_conductor", None]}, None]}
            }}},
            "calificacion_promedio_recibida": {"$round": [
                {"$ifNull": [{"$avg": "$calificaciones_recibidas.calificacion"}, 0]}, 2
            ]}
        }}
    ]
    resultado = list(db["usuarios_ref"].aggregate(pipeline))
    if not resultado:
        raise HTTPException(status_code=404, detail="El pasajero no está sincronizado en usuarios_ref.")
    return resultado[0]
