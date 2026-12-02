const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

// Parametros
const CONDUCTOR = 1000000001;
const DESDE = ISODate("2026-01-01T00:00:00-05:00");
const HASTA = ISODate("2026-12-31T23:59:59-05:00");
const TZ = "America/Bogota";

db.resenas_conductor.aggregate([
  {
    $match: {
      conductor_documento: CONDUCTOR,
      fecha_creacion: {
        $gte: DESDE,
        $lte: HASTA
      }
    }
  },
  {
    $facet: {
      indicadores_generales: [
        {
          $group: {
            _id: null,
            calificacion_promedio_general: {
              $avg: {
                $cond: [{ $ne: ["$estado", "eliminada"] }, "$calificacion", null]
              }
            },
            total_resenas_activas: {
              $sum: {
                $cond: [{ $ne: ["$estado", "eliminada"] }, 1, 0]
              }
            },
            total_resenas_respondidas: {
              $sum: {
                $cond: [
                  {
                    $and: [
                      { $ne: ["$estado", "eliminada"] },
                      { $ne: [{ $ifNull: ["$respuesta_conductor", null] }, null] }
                    ]
                  },
                  1,
                  0
                ]
              }
            },
            resenas_eliminadas: {
              $sum: {
                $cond: [{ $eq: ["$estado", "eliminada"] }, 1, 0]
              }
            }
          }
        },
        {
          $project: {
            _id: 0,
            calificacion_promedio_general: {
              $round: [{ $ifNull: ["$calificacion_promedio_general", 0] }, 2]
            },
            total_resenas_recibidas: "$total_resenas_activas",
            porcentaje_respondidas: {
              $cond: [
                { $gt: ["$total_resenas_activas", 0] },
                {
                  $round: [
                    { $multiply: [{ $divide: ["$total_resenas_respondidas", "$total_resenas_activas"] }, 100] },
                    2
                  ]
                },
                0
              ]
            },
            resenas_eliminadas: 1
          }
        }
      ],
      evolucion_tiempo: [
        {
          $match: {
            estado: { $ne: "eliminada" }
          }
        },
        {
          $group: {
            _id: {
              anio: { $year: { date: "$fecha_creacion", timezone: TZ } },
              mes: { $month: { date: "$fecha_creacion", timezone: TZ } }
            },
            calificacion_promedio: { $avg: "$calificacion" },
            cantidad_resenas: { $sum: 1 }
          }
        },
        {
          $project: {
            _id: 0,
            anio: "$_id.anio",
            mes: "$_id.mes",
            calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
            cantidad_resenas: 1
          }
        },
        {
          $sort: { anio: 1, mes: 1 }
        }
      ]
    }
  }
]);