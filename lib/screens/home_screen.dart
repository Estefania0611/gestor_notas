import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/note.dart';
import '../widgets/note_card.dart';
import 'package:gestor_notas/screens/note_from_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> notas = [];

  @override
  void initState() {
    super.initState();
    cargarNotas();
  }

  void cargarNotas() async {
    final data = await DBHelper().getNotas();
    setState(() {
      notas = data;
    });
  }

  void eliminarNota(int id) async {
    await DBHelper().deleteNota(id);
    cargarNotas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notas")),
      body: notas.isEmpty
          ? const Center(child: Text("No hay notas"))
          : ListView.builder(
              itemCount: notas.length,
              itemBuilder: (context, index) {
                final nota = notas[index];
                return NoteCard(
                  note: nota,
                  onEdit: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NoteFormScreen(note: nota),
                      ),
                    );
                    cargarNotas();
                  },
                  onDelete: () => eliminarNota(nota.id!),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NoteFormScreen()),
          );
          cargarNotas();
        },
      ),
    );
  }
}
