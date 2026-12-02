const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

// Parametros
const UNIVERSIDAD = "Universidad de los Andes";

// El promedio zonal se calcula con TODOS los conductores de cada zona (de cualquier
// universidad); solo al final se filtran los conductores de la universidad elegida.

db.usuarios_ref.aggregate([
  {
    $match: {
      rol: "CONDUCTOR"
    }
  },
  {
    $lookup: {
      from: "resenas_conductor",
      let: { doc_conductor: "$documento" },
      pipeline: [
        {
          $match: {
            $expr: { $eq: ["$conductor_documento", "$$doc_conductor"] },
            estado: { $in: ["publicada", "destacada"] }
          }
        }
      ],
      as: "resenas"
    }
  },
  {
    $project: {
      _id: 0,
      conductor_documento: "$documento",
      nombre_conductor: { $concat: ["$nombre", " ", "$apellido"] },
      universidad: 1,
      zona_tarifaria_origen: { $ifNull: ["$zona_tarifaria_origen", "SIN_ZONA"] },
      total_resenas: { $size: "$resenas" },
      calificacion_promedio: {
        $cond: [
          { $gt: [{ $size: "$resenas" }, 0] },
          { $round: [{ $avg: "$resenas.calificacion" }, 2] },
          null
        ]
      },
      resenas_respondidas: {
        $size: {
          $filter: {
            input: "$resenas",
            as: "r",
            cond: { $ne: [{ $ifNull: ["$$r.respuesta_conductor", null] }, null] }
          }
        }
      }
    }
  },
  {
    $addFields: {
      porcentaje_respuesta: {
        $cond: [
          { $gt: ["$total_resenas", 0] },
          { $round: [{ $multiply: [{ $divide: ["$resenas_respondidas", "$total_resenas"] }, 100] }, 2] },
          0
        ]
      }
    }
  },
  {
    $group: {
      _id: "$zona_tarifaria_origen",
      promedio_zonal: { $avg: "$calificacion_promedio" },
      conductores: { $push: "$$ROOT" }
    }
  },
  {
    $unwind: "$conductores"
  },
  {
    $project: {
      _id: 0,
      conductor_documento: "$conductores.conductor_documento",
      nombre_conductor: "$conductores.nombre_conductor",
      universidad: "$conductores.universidad",
      zona_tarifaria_origen: "$_id",
      calificacion_promedio: "$conductores.calificacion_promedio",
      promedio_zonal: { $round: ["$promedio_zonal", 2] },
      total_resenas: "$conductores.total_resenas",
      porcentaje_respuesta: "$conductores.porcentaje_respuesta",
      debajo_promedio_zonal: {
        $cond: [
          {
            $and: [
              { $ne: ["$conductores.calificacion_promedio", null] },
              { $ne: ["$promedio_zonal", null] },
              { $lt: ["$conductores.calificacion_promedio", { $round: ["$promedio_zonal", 2] }] }
            ]
          },
          true,
          false
        ]
      }
    }
  },
  {
    $match: { universidad: UNIVERSIDAD }
  },
  {
    $sort: {
      zona_tarifaria_origen: 1,
      calificacion_promedio: -1
    }
  }
]);