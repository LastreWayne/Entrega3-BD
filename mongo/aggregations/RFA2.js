const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

// Parametros
const PASAJERO = 1000000021;
const DESDE = ISODate("2026-01-01T00:00:00-05:00");
const HASTA = ISODate("2026-12-31T23:59:59-05:00");

db.usuarios_ref.aggregate([
  {
    $match: {
      documento: PASAJERO
    }
  },
  {
    $lookup: {
      from: "resenas_conductor",
      let: { doc_pasajero: "$documento" },
      pipeline: [
        {
          $match: {
            $expr: { $eq: ["$pasajero_documento", "$$doc_pasajero"] },
            fecha_creacion: {
              $gte: DESDE,
              $lte: HASTA
            }
          }
        }
      ],
      as: "resenas_escritas"
    }
  },
  {
    $lookup: {
      from: "calificaciones_pasajero",
      let: { doc_pasajero: "$documento" },
      pipeline: [
        {
          $match: {
            $expr: { $eq: ["$pasajero_documento", "$$doc_pasajero"] },
            fecha_creacion: {
              $gte: DESDE,
              $lte: HASTA
            }
          }
        }
      ],
      as: "calificaciones_recibidas"
    }
  },
  {
    $project: {
      _id: 0,
      pasajero_documento: "$documento",
      nombre_pasajero: { $concat: ["$nombre", " ", "$apellido"] },
      total_resenas_escritas: { $size: "$resenas_escritas" },
      calificacion_promedio_otorgada: {
        // Igual que RFA1: el promedio solo considera resenas no eliminadas
        $round: [{ $ifNull: [{ $avg: {
          $map: {
            input: {
              $filter: {
                input: "$resenas_escritas",
                as: "r",
                cond: { $ne: ["$$r.estado", "eliminada"] }
              }
            },
            as: "r",
            in: "$$r.calificacion"
          }
        } }, 0] }, 2]
      },
      resenas_con_respuesta: {
        $size: {
          $filter: {
            input: "$resenas_escritas",
            as: "r",
            cond: { $ne: [{ $ifNull: ["$$r.respuesta_conductor", null] }, null] }
          }
        }
      },
      calificacion_promedio_recibida: {
        $round: [{ $ifNull: [{ $avg: "$calificaciones_recibidas.calificacion" }, 0] }, 2]
      }
    }
  }
]);