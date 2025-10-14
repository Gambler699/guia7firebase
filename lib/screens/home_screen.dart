import 'package:flutter/material.dart';
import 'add_person_screen.dart';
import 'list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Agregar persona"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AddPersonScreen()));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Ver lista"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ListScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
