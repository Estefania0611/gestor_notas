class Note {
  int? id;
  String titulo;
  String contenido;
  String fecha;

  Note({
    this.id,
    required this.titulo,
    required this.contenido,
    required this.fecha,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'titulo': titulo, 'contenido': contenido, 'fecha': fecha};
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      titulo: map['titulo'],
      contenido: map['contenido'],
      fecha: map['fecha'],
    );
  }
}
