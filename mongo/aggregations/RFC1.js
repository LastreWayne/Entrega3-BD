const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

// Parametros (en la API llegan como query params)
const DESDE = ISODate("2026-01-01T00:00:00-05:00");
const HASTA = ISODate("2026-12-31T23:59:59-05:00");
const ZONA = "ZONA_CENTRO"; // null = todas las zonas

const filtroConductor = { rol: "CONDUCTOR" };
if (ZONA) filtroConductor.zona_tarifaria_origen = ZONA; // filtro opcional por zona tarifaria de origen

db.usuarios_ref.aggregate([
  {
    $match: filtroConductor
  },
  {
    $lookup: {
      from: "resenas_conductor",
      let: { doc_conductor: "$documento" },
      pipeline: [
        {
          $match: {
            $expr: { $eq: ["$conductor_documento", "$$doc_conductor"] },
            estado: { $in: ["publicada", "destacada"] },
            fecha_creacion: {
              $gte: DESDE,
              $lte: HASTA
            }
          }
        }
      ],
      as: "resenas_periodo"
    }
  },
  {
    $match: {
      "resenas_periodo.0": { $exists: true }
    }
  },
  {
    $lookup: {
      from: "viajes_ref",
      let: { doc_conductor: "$documento" },
      pipeline: [
        {
          $match: {
            $expr: { $eq: ["$conductor_documento", "$$doc_conductor"] },
            fecha_completado: {
              $gte: DESDE,
              $lte: HASTA
            }
          }
        }
      ],
      as: "viajes_periodo"
    }
  },
  {
    $project: {
      _id: 0,
      conductor_documento: "$documento",
      nombre_conductor: { $concat: ["$nombre", " ", "$apellido"] },
      zona_tarifaria_origen: 1,
      calificacion_promedio: { $round: [{ $avg: "$resenas_periodo.calificacion" }, 2] },
      total_resenas: { $size: "$resenas_periodo" },
      viajes_completados: { $size: "$viajes_periodo" }
    }
  },
  {
    $sort: {
      calificacion_promedio: -1,
      total_resenas: -1
    }
  },
  {
    $limit: 10
  }
]);