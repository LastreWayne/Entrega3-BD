// Wheels Alpes - Entrega 3: esquemas de validacion ($jsonSchema)
// Ejecutar DESPUES de 01_crear_colecciones.js:
//   mongosh "<MONGO_URI>" --file 02_aplicar_validadores.js
// Fuente de verdad: validators/*.json (este script se genera a partir de ellos).
const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01_crear_colecciones.js
use(DB_NAME);

db.runCommand({
  collMod: "usuarios_ref",
  validator: {
    "$jsonSchema": {
      "bsonType": "object",
      "required": [
        "documento",
        "nombre",
        "apellido",
        "universidad",
        "rol",
        "fecha_sincronizacion"
      ],
      "properties": {
        "_id": {
          "bsonType": "objectId"
        },
        "documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "nombre": {
          "bsonType": "string"
        },
        "apellido": {
          "bsonType": "string"
        },
        "universidad": {
          "bsonType": "string"
        },
        "rol": {
          "enum": [
            "CONDUCTOR",
            "PASAJERO"
          ],
          "description": "Rol de la cuenta en Oracle (APP_USUARIO.rol)"
        },
        "fecha_sincronizacion": {
          "bsonType": "date"
        },
        "zona_tarifaria_origen": {
          "bsonType": "string"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.runCommand({
  collMod: "viajes_ref",
  validator: {
    "$jsonSchema": {
      "bsonType": "object",
      "required": [
        "id_viaje",
        "conductor_documento",
        "placa",
        "fecha_completado",
        "participantes",
        "fecha_sincronizacion"
      ],
      "properties": {
        "_id": {
          "bsonType": "objectId"
        },
        "id_viaje": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "conductor_documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "placa": {
          "bsonType": "string"
        },
        "fecha_completado": {
          "bsonType": "date"
        },
        "participantes": {
          "bsonType": "array",
          "items": {
            "bsonType": [
              "int",
              "long"
            ]
          }
        },
        "fecha_sincronizacion": {
          "bsonType": "date"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.runCommand({
  collMod: "resenas_conductor",
  validator: {
    "$jsonSchema": {
      "bsonType": "object",
      "required": [
        "id_viaje",
        "pasajero_documento",
        "conductor_documento",
        "calificacion",
        "comentario",
        "fecha_creacion",
        "fecha_actualizacion",
        "estado",
        "utilidad"
      ],
      "properties": {
        "_id": {
          "bsonType": "objectId"
        },
        "id_viaje": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "pasajero_documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "conductor_documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "calificacion": {
          "bsonType": "int",
          "minimum": 1,
          "maximum": 5,
          "description": "Estrellas de 1 a 5"
        },
        "comentario": {
          "bsonType": "string"
        },
        "fecha_creacion": {
          "bsonType": "date"
        },
        "fecha_actualizacion": {
          "bsonType": "date"
        },
        "estado": {
          "enum": [
            "publicada",
            "eliminada",
            "destacada"
          ],
          "description": "Estado de la resena"
        },
        "utilidad": {
          "bsonType": [
            "int",
            "long"
          ],
          "minimum": 0
        },
        "respuesta_conductor": {
          "bsonType": "object",
          "required": [
            "texto",
            "fecha_creacion",
            "fecha_actualizacion"
          ],
          "properties": {
            "texto": {
              "bsonType": "string"
            },
            "fecha_creacion": {
              "bsonType": "date"
            },
            "fecha_actualizacion": {
              "bsonType": "date"
            }
          }
        },
        "eliminacion": {
          "bsonType": "object",
          "required": [
            "por",
            "fecha"
          ],
          "properties": {
            "por": {
              "enum": [
                "pasajero",
                "conductor"
              ],
              "description": "Quien elimino la resena"
            },
            "fecha": {
              "bsonType": "date"
            },
            "motivo": {
              "bsonType": "string"
            }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.runCommand({
  collMod: "calificaciones_pasajero",
  validator: {
    "$jsonSchema": {
      "bsonType": "object",
      "required": [
        "id_viaje",
        "conductor_documento",
        "pasajero_documento",
        "calificacion",
        "fecha_creacion",
        "fecha_actualizacion"
      ],
      "properties": {
        "_id": {
          "bsonType": "objectId"
        },
        "id_viaje": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "conductor_documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "pasajero_documento": {
          "bsonType": [
            "int",
            "long"
          ]
        },
        "calificacion": {
          "bsonType": "int",
          "minimum": 1,
          "maximum": 5,
          "description": "Estrellas de 1 a 5"
        },
        "comentario": {
          "bsonType": "string"
        },
        "fecha_creacion": {
          "bsonType": "date"
        },
        "fecha_actualizacion": {
          "bsonType": "date"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});
