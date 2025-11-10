import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // Obtener la colección de 'persona'
  final CollectionReference personas = FirebaseFirestore.instance.collection(
    'persona',
  );

  // READ: Obtener personas de la base de datos
  Stream<QuerySnapshot> getPersonasStream() {
    // Ordenamos los documentos por marca en orden ascendente
    final personasStream = personas
        .orderBy('marca', descending: false)
        .snapshots();
    return personasStream;
  }

  // --- LOS MÉTODOS DEBEN IR AQUÍ ADENTRO ---

  // CREATE: Añadir una nueva persona
  Future<void> addPersona(String marca, String vehiculo) {
    return personas.add({
      'marca': marca,
      'vehiculo': vehiculo,
      'timestamp': Timestamp.now(), // Es bueno guardar la fecha de creación
    });
  }

  // UPDATE: Actualizar una persona dado su ID de documento
  Future<void> updatePersona(
    String docID,
    String nuevaMarca,
    String nuevoVehiculo,
  ) {
    return personas.doc(docID).update({
      'marca': nuevaMarca,
      'vehiculo': nuevoVehiculo,
      'timestamp': Timestamp.now(), // Actualiza también la fecha
    });
  }

  // DELETE: Borrar una persona dado su ID de documento
  Future<void> deletePersona(String docID) {
    return personas.doc(docID).delete();
  }
}
