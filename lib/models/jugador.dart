class Jugador {
  final String id;
  final String nombre;
  final DateTime fechaRegistro;

  Jugador(
      {required this.id, required this.nombre, required this.fechaRegistro});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }
}
