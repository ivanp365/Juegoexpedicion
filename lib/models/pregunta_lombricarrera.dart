class PreguntaLombri {
  final String categoria;
  final String color;
  final String texto;
  final List<String> opciones;
  final int indiceCorrecto;
  final String retroalimentacion;

  const PreguntaLombri({
    required this.categoria,
    required this.color,
    required this.texto,
    required this.opciones,
    required this.indiceCorrecto,
    required this.retroalimentacion,
  });
}