import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'firestore_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirestoreService firestoreService = FirestoreService();
  final TextEditingController marcaController = TextEditingController();
  final TextEditingController vehiculoController = TextEditingController();

  void openFormBox({
    String? docID,
    String? marcaActual,
    String? vehiculoActual,
  }) {
    if (docID != null) {
      marcaController.text = marcaActual ?? '';
      vehiculoController.text = vehiculoActual ?? '';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(docID == null ? "Añadir Vehículo" : "Actualizar Vehículo"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: marcaController,
              decoration: const InputDecoration(hintText: "Marca"),
            ),
            TextField(
              controller: vehiculoController,
              decoration: const InputDecoration(hintText: "Vehículo"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (docID == null) {
                // Añadir el nuevo vehículo
                firestoreService.addPersona(
                  marcaController.text,
                  vehiculoController.text,
                );
              } else {
                // Actualizar el vehículo existente
                firestoreService.updatePersona(
                  docID,
                  marcaController.text,
                  vehiculoController.text,
                );
              }

              // Limpiar los controladores y cerrar el diálogo
              marcaController.clear();
              vehiculoController.clear();
              Navigator.pop(context);
            },
            // El texto del botón cambia si estamos creando o actualizando
            child: Text(docID == null ? "Añadir" : "Actualizar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vehículos y Marcas")),

      // Botón flotante para AÑADIR
      floatingActionButton: FloatingActionButton(
        onPressed: () => openFormBox(), // Llama a la función para crear
        child: const Icon(Icons.add),
      ),

      // Cuerpo de la app
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getPersonasStream(),
        builder: (context, snapshot) {
          // Si hay datos, los mostramos en una lista
          if (snapshot.hasData) {
            List personasList = snapshot.data!.docs;

            return ListView.builder(
              itemCount: personasList.length,
              itemBuilder: (context, index) {
                // Obtenemos cada documento individual
                DocumentSnapshot document = personasList[index];
                String docID = document.id;

                // Obtenemos los datos del documento en un mapa
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                String marcaText = data['marca'];
                String vehiculoText = data['vehiculo'];

                // Mostramos como un ListTile con los botones de editar/borrar
                return ListTile(
                  title: Text(marcaText),
                  subtitle: Text(vehiculoText),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Botón de Editar
                      IconButton(
                        onPressed: () {
                          // Llama a la función para ACTUALIZAR
                          openFormBox(
                            docID: docID,
                            marcaActual: marcaText,
                            vehiculoActual: vehiculoText,
                          );
                        },
                        icon: const Icon(Icons.edit),
                      ),
                      // Botón de Eliminar
                      IconButton(
                        onPressed: () => firestoreService.deletePersona(docID),
                        icon: const Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return const Text("Hubo un error al cargar los datos.");
          } else {
            // Si está cargando, mostramos un spinner
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
