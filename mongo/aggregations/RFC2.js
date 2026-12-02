const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

// Parametros (en la API llegan como path/query params)
const CONDUCTOR = 1000000001;
const ANIO = 2026;
const TZ = "America/Bogota"; // los meses se calculan en hora de Colombia, no en UTC
const DESDE = new Date(`${ANIO}-01-01T00:00:00-05:00`);
const HASTA = new Date(`${ANIO + 1}-01-01T00:00:00-05:00`);

db.resenas_conductor.aggregate([
  {
    $match: {
      conductor_documento: CONDUCTOR,
      estado: { $in: ["publicada", "destacada"] },
      fecha_creacion: {
        $gte: DESDE,
        $lt: HASTA
      }
    }
  },
  {
    $group: {
      _id: {
        anio: { $year: { date: "$fecha_creacion", timezone: TZ } },
        mes: { $month: { date: "$fecha_creacion", timezone: TZ } }
      },
      calificacion_promedio: { $avg: "$calificacion" },
      total_resenas: { $sum: 1 }
    }
  },
  {
    $project: {
      _id: 0,
      anio: "$_id.anio",
      mes: "$_id.mes",
      calificacion_promedio: { $round: ["$calificacion_promedio", 2] },
      total_resenas: 1
    }
  },
  {
    $sort: {
      anio: 1,
      mes: 1
    }
  }
]);