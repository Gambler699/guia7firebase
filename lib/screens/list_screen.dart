import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final personas = FirebaseFirestore.instance.collection('personas');

    return Scaffold(
      appBar: AppBar(title: const Text('Lista de personas')),
      body: StreamBuilder<QuerySnapshot>(
        stream: personas.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Text('Error al cargar datos');
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.docs;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final persona = data[index];
              final id = persona.id;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(
                    '${persona['nombre']} ${persona['apellido']}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('DNI: ${persona['dni']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          final nuevo = await _editarDialog(
                            context,
                            persona['nombre'],
                            persona['apellido'],
                            persona['dni'],
                          );
                          if (nuevo != null) {
                            await personas.doc(id).update(nuevo);
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => personas.doc(id).delete(),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<Map<String, dynamic>?> _editarDialog(
      BuildContext context, String nombre, String apellido, String dni) async {
    final nombreCtrl = TextEditingController(text: nombre);
    final apellidoCtrl = TextEditingController(text: apellido);
    final dniCtrl = TextEditingController(text: dni);

    return showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Editar persona'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre')),
              TextField(
                  controller: apellidoCtrl,
                  decoration: const InputDecoration(labelText: 'Apellido')),
              TextField(
                controller: dniCtrl,
                decoration: const InputDecoration(labelText: 'DNI'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, {
                  'nombre': nombreCtrl.text,
                  'apellido': apellidoCtrl.text,
                  'dni': dniCtrl.text,
                });
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }
}
