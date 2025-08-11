import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/db_helper.dart';
import '../models/note.dart';

class NoteFormScreen extends StatefulWidget {
  final Note? note;
  const NoteFormScreen({super.key, this.note});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _contenidoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _tituloController.text = widget.note!.titulo;
      _contenidoController.text = widget.note!.contenido;
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _contenidoController.dispose();
    super.dispose();
  }

  void guardarNota() async {
    if (_formKey.currentState!.validate()) {
      final fecha = DateFormat('yyyy-MM-dd – kk:mm').format(DateTime.now());
      if (widget.note == null) {
        await DBHelper().insertNota(
          Note(
            titulo: _tituloController.text,
            contenido: _contenidoController.text,
            fecha: fecha,
          ),
        );
      } else {
        await DBHelper().updateNota(
          Note(
            id: widget.note!.id,
            titulo: _tituloController.text,
            contenido: _contenidoController.text,
            fecha: fecha,
          ),
        );
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Nueva Nota" : "Editar Nota"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (value) =>
                    value!.isEmpty ? "Ingrese un título" : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _contenidoController,
                maxLines: 5,
                decoration: const InputDecoration(labelText: "Contenido"),
                validator: (value) =>
                    value!.isEmpty ? "Ingrese contenido" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: guardarNota,
                icon: const Icon(Icons.save),
                label: const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
