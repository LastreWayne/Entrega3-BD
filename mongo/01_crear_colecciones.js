// Wheels Alpes - Entrega 3: creacion de colecciones e indices
// Ejecutar con: mongosh "<MONGO_URI>" --file 01_crear_colecciones.js
// IMPORTANTE: el servidor del curso solo permite escribir en la BD asignada al grupo.
const DB_NAME = "ISIS2304F13202620"; // <-- cambiar si el grupo usa otra BD
use(DB_NAME);

db.createCollection("usuarios_ref");
db.createCollection("viajes_ref");
db.createCollection("resenas_conductor");
db.createCollection("calificaciones_pasajero");

// ---------- Indices de integridad (unicos) ----------
// Un usuario/viaje de Oracle se sincroniza una sola vez
db.usuarios_ref.createIndex({ documento: 1 }, { unique: true, name: "uq_usuario_documento" });
db.viajes_ref.createIndex({ id_viaje: 1 }, { unique: true, name: "uq_viaje_id" });

// RF1: un pasajero no puede resenar dos veces el mismo recorrido
db.resenas_conductor.createIndex(
  { id_viaje: 1, pasajero_documento: 1 },
  { unique: true, name: "uq_resena_viaje_pasajero" }
);

// RF6: un conductor no puede calificar dos veces al mismo pasajero en el mismo recorrido
// (el conductor queda determinado por id_viaje)
db.calificaciones_pasajero.createIndex(
  { id_viaje: 1, pasajero_documento: 1 },
  { unique: true, name: "uq_calificacion_viaje_pasajero" }
);
