const DB_NAME = "ISIS2304F13202620"; // <-- misma BD que en 01 y 02
use(DB_NAME);

db.usuarios_ref.insertMany([
  {
    documento: NumberInt(1000000001),
    nombre: "Carlos",
    apellido: "Mendoza",
    universidad: "Universidad de los Andes",
    rol: "CONDUCTOR",
    zona_tarifaria_origen: "ZONA_CENTRO",
    fecha_sincronizacion: ISODate("2026-01-10T08:00:00Z")
  },
  {
    documento: NumberInt(1000000002),
    nombre: "Laura",
    apellido: "Gomez",
    universidad: "Universidad de los Andes",
    rol: "CONDUCTOR",
    zona_tarifaria_origen: "ZONA_CENTRO",
    fecha_sincronizacion: ISODate("2026-01-10T08:05:00Z")
  },
  {
    documento: NumberInt(1000000003),
    nombre: "Andres",
    apellido: "Pardo",
    universidad: "Universidad de los Andes",
    rol: "CONDUCTOR",
    zona_tarifaria_origen: "ZONA_NORTE",
    fecha_sincronizacion: ISODate("2026-01-11T09:00:00Z")
  },
  {
    documento: NumberInt(1000000004),
    nombre: "Sofia",
    apellido: "Vargas",
    universidad: "Pontificia Universidad Javeriana",
    rol: "CONDUCTOR",
    zona_tarifaria_origen: "ZONA_CENTRO",
    fecha_sincronizacion: ISODate("2026-01-12T10:00:00Z")
  },
  {
    documento: NumberInt(1000000021),
    nombre: "Mateo",
    apellido: "Rios",
    universidad: "Universidad de los Andes",
    rol: "PASAJERO",
    fecha_sincronizacion: ISODate("2026-01-10T08:10:00Z")
  },
  {
    documento: NumberInt(1000000022),
    nombre: "Valentina",
    apellido: "Ruiz",
    universidad: "Universidad de los Andes",
    rol: "PASAJERO",
    fecha_sincronizacion: ISODate("2026-01-10T08:15:00Z")
  },
  {
    documento: NumberInt(1000000023),
    nombre: "Nicolas",
    apellido: "Silva",
    universidad: "Pontificia Universidad Javeriana",
    rol: "PASAJERO",
    fecha_sincronizacion: ISODate("2026-01-12T10:15:00Z")
  }
]);

db.viajes_ref.insertMany([
  {
    id_viaje: NumberInt(101),
    conductor_documento: NumberInt(1000000001),
    placa: "WAL001",
    fecha_completado: ISODate("2026-01-20T18:30:00Z"),
    participantes: [NumberInt(1000000021), NumberInt(1000000022)],
    fecha_sincronizacion: ISODate("2026-01-20T18:35:00Z")
  },
  {
    id_viaje: NumberInt(102),
    conductor_documento: NumberInt(1000000001),
    placa: "WAL001",
    fecha_completado: ISODate("2026-02-14T17:00:00Z"),
    participantes: [NumberInt(1000000022)],
    fecha_sincronizacion: ISODate("2026-02-14T17:05:00Z")
  },
  {
    id_viaje: NumberInt(103),
    conductor_documento: NumberInt(1000000001),
    placa: "WAL001",
    fecha_completado: ISODate("2026-03-10T19:00:00Z"),
    participantes: [NumberInt(1000000021)],
    fecha_sincronizacion: ISODate("2026-03-10T19:05:00Z")
  },
  {
    id_viaje: NumberInt(104),
    conductor_documento: NumberInt(1000000001),
    placa: "WAL001",
    fecha_completado: ISODate("2026-03-22T20:00:00Z"),
    participantes: [NumberInt(1000000023)],
    fecha_sincronizacion: ISODate("2026-03-22T20:05:00Z")
  },
  {
    id_viaje: NumberInt(105),
    conductor_documento: NumberInt(1000000002),
    placa: "WAL002",
    fecha_completado: ISODate("2026-02-18T16:30:00Z"),
    participantes: [NumberInt(1000000021)],
    fecha_sincronizacion: ISODate("2026-02-18T16:35:00Z")
  },
  {
    id_viaje: NumberInt(106),
    conductor_documento: NumberInt(1000000002),
    placa: "WAL002",
    fecha_completado: ISODate("2026-03-15T18:00:00Z"),
    participantes: [NumberInt(1000000022)],
    fecha_sincronizacion: ISODate("2026-03-15T18:05:00Z")
  },
  {
    id_viaje: NumberInt(107),
    conductor_documento: NumberInt(1000000003),
    placa: "WAL003",
    fecha_completado: ISODate("2026-04-05T14:00:00Z"),
    participantes: [NumberInt(1000000021)],
    fecha_sincronizacion: ISODate("2026-04-05T14:05:00Z")
  },
  {
    id_viaje: NumberInt(108),
    conductor_documento: NumberInt(1000000004),
    placa: "WAL004",
    fecha_completado: ISODate("2026-04-12T15:30:00Z"),
    participantes: [NumberInt(1000000023)],
    fecha_sincronizacion: ISODate("2026-04-12T15:35:00Z")
  },
  // Viajes completados SIN resena ni calificacion: permiten probar RF1 y RF6 en vivo desde APEX
  {
    id_viaje: NumberInt(109),
    conductor_documento: NumberInt(1000000001),
    placa: "WAL001",
    fecha_completado: ISODate("2026-11-25T18:00:00Z"),
    participantes: [NumberInt(1000000021), NumberInt(1000000022)],
    fecha_sincronizacion: ISODate("2026-11-25T18:05:00Z")
  },
  {
    id_viaje: NumberInt(110),
    conductor_documento: NumberInt(1000000002),
    placa: "WAL002",
    fecha_completado: ISODate("2026-11-27T07:30:00Z"),
    participantes: [NumberInt(1000000021), NumberInt(1000000023)],
    fecha_sincronizacion: ISODate("2026-11-27T07:35:00Z")
  },
  {
    id_viaje: NumberInt(111),
    conductor_documento: NumberInt(1000000003),
    placa: "WAL003",
    fecha_completado: ISODate("2026-11-28T17:15:00Z"),
    participantes: [NumberInt(1000000022)],
    fecha_sincronizacion: ISODate("2026-11-28T17:20:00Z")
  }
]);

db.resenas_conductor.insertMany([
  {
    id_viaje: NumberInt(101),
    pasajero_documento: NumberInt(1000000021),
    conductor_documento: NumberInt(1000000001),
    calificacion: NumberInt(5),
    comentario: "Excelente conductor, muy puntual y ruta rapida.",
    fecha_creacion: ISODate("2026-01-20T19:00:00Z"),
    fecha_actualizacion: ISODate("2026-01-20T19:00:00Z"),
    estado: "publicada",
    utilidad: NumberInt(4),
    respuesta_conductor: {
      texto: "Muchas gracias Mateo, excelente pasajero.",
      fecha_creacion: ISODate("2026-01-20T20:00:00Z"),
      fecha_actualizacion: ISODate("2026-01-20T20:00:00Z")
    }
  },
  {
    id_viaje: NumberInt(102),
    pasajero_documento: NumberInt(1000000022),
    conductor_documento: NumberInt(1000000001),
    calificacion: NumberInt(4),
    comentario: "Buen viaje y carro muy limpio.",
    fecha_creacion: ISODate("2026-02-14T18:00:00Z"),
    fecha_actualizacion: ISODate("2026-02-14T18:00:00Z"),
    estado: "destacada",
    utilidad: NumberInt(6),
    respuesta_conductor: {
      texto: "Gracias Valentina, con gusto.",
      fecha_creacion: ISODate("2026-02-14T19:00:00Z"),
      fecha_actualizacion: ISODate("2026-02-14T19:00:00Z")
    }
  },
  {
    id_viaje: NumberInt(103),
    pasajero_documento: NumberInt(1000000021),
    conductor_documento: NumberInt(1000000001),
    calificacion: NumberInt(5),
    comentario: "Segundo viaje con Carlos y todo perfecto.",
    fecha_creacion: ISODate("2026-03-10T19:30:00Z"),
    fecha_actualizacion: ISODate("2026-03-10T19:30:00Z"),
    estado: "publicada",
    utilidad: NumberInt(2)
  },
  {
    id_viaje: NumberInt(104),
    pasajero_documento: NumberInt(1000000023),
    conductor_documento: NumberInt(1000000001),
    calificacion: NumberInt(1),
    comentario: "Comentario inapropiado fuera de contexto.",
    fecha_creacion: ISODate("2026-03-22T20:30:00Z"),
    fecha_actualizacion: ISODate("2026-03-22T21:00:00Z"),
    estado: "eliminada",
    utilidad: NumberInt(0),
    eliminacion: {
      por: "conductor",
      fecha: ISODate("2026-03-22T21:00:00Z"),
      motivo: "Incumple politicas de convivencia digital"
    }
  },
  {
    id_viaje: NumberInt(105),
    pasajero_documento: NumberInt(1000000021),
    conductor_documento: NumberInt(1000000002),
    calificacion: NumberInt(3),
    comentario: "Hubo algo de demora en el punto de encuentro.",
    fecha_creacion: ISODate("2026-02-18T17:15:00Z"),
    fecha_actualizacion: ISODate("2026-02-18T17:15:00Z"),
    estado: "publicada",
    utilidad: NumberInt(1)
  },
  {
    id_viaje: NumberInt(106),
    pasajero_documento: NumberInt(1000000022),
    conductor_documento: NumberInt(1000000002),
    calificacion: NumberInt(4),
    comentario: "Conduccion tranquila y segura.",
    fecha_creacion: ISODate("2026-03-15T18:40:00Z"),
    fecha_actualizacion: ISODate("2026-03-15T18:40:00Z"),
    estado: "publicada",
    utilidad: NumberInt(3),
    respuesta_conductor: {
      texto: "Gracias por tu comentario Valentina.",
      fecha_creacion: ISODate("2026-03-15T19:10:00Z"),
      fecha_actualizacion: ISODate("2026-03-15T19:10:00Z")
    }
  },
  {
    id_viaje: NumberInt(107),
    pasajero_documento: NumberInt(1000000021),
    conductor_documento: NumberInt(1000000003),
    calificacion: NumberInt(5),
    comentario: "Muy buen servicio hacia el norte.",
    fecha_creacion: ISODate("2026-04-05T14:45:00Z"),
    fecha_actualizacion: ISODate("2026-04-05T14:45:00Z"),
    estado: "publicada",
    utilidad: NumberInt(5),
    respuesta_conductor: {
      texto: "A la orden Mateo.",
      fecha_creacion: ISODate("2026-04-05T15:00:00Z"),
      fecha_actualizacion: ISODate("2026-04-05T15:00:00Z")
    }
  },
  {
    id_viaje: NumberInt(108),
    pasajero_documento: NumberInt(1000000023),
    conductor_documento: NumberInt(1000000004),
    calificacion: NumberInt(5),
    comentario: "Excelente viaje desde el centro.",
    fecha_creacion: ISODate("2026-04-12T16:00:00Z"),
    fecha_actualizacion: ISODate("2026-04-12T16:00:00Z"),
    estado: "publicada",
    utilidad: NumberInt(2)
  }
]);

db.calificaciones_pasajero.insertMany([
  {
    id_viaje: NumberInt(101),
    conductor_documento: NumberInt(1000000001),
    pasajero_documento: NumberInt(1000000021),
    calificacion: NumberInt(5),
    comentario: "Pasajero puntual en el punto de salida.",
    fecha_creacion: ISODate("2026-01-20T19:05:00Z"),
    fecha_actualizacion: ISODate("2026-01-20T19:05:00Z")
  },
  {
    id_viaje: NumberInt(103),
    conductor_documento: NumberInt(1000000001),
    pasajero_documento: NumberInt(1000000021),
    calificacion: NumberInt(4),
    comentario: "Buen comportamiento durante el trayecto.",
    fecha_creacion: ISODate("2026-03-10T19:35:00Z"),
    fecha_actualizacion: ISODate("2026-03-10T19:35:00Z")
  },
  {
    id_viaje: NumberInt(105),
    conductor_documento: NumberInt(1000000002),
    pasajero_documento: NumberInt(1000000021),
    calificacion: NumberInt(5),
    comentario: "Muy amable.",
    fecha_creacion: ISODate("2026-02-18T17:20:00Z"),
    fecha_actualizacion: ISODate("2026-02-18T17:20:00Z")
  },
  {
    id_viaje: NumberInt(102),
    conductor_documento: NumberInt(1000000001),
    pasajero_documento: NumberInt(1000000022),
    calificacion: NumberInt(5),
    comentario: "Excelente pasajera.",
    fecha_creacion: ISODate("2026-02-14T18:10:00Z"),
    fecha_actualizacion: ISODate("2026-02-14T18:10:00Z")
  }
]);