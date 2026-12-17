class Partida {
  final String idJugador;
  final String
      minijuego; // Ej: 'Clasificatón', 'LombriCarrera', 'Tesoros Ambientales'
  final int puntaje;
  final DateTime fecha;

  // --- Campos nuevos para telemetría HCI (antes no existían) ---
  final int tiempoSegundos;
  final int toquesInvalidos;
  final int aperturasInstrucciones;
  final int monedasObtenidas;

  Partida({
    required this.idJugador,
    required this.minijuego,
    required this.puntaje,
    required this.fecha,
    this.tiempoSegundos = 0,
    this.toquesInvalidos = 0,
    this.aperturasInstrucciones = 0,
    this.monedasObtenidas = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'idJugador': idJugador,
      'minijuego': minijuego,
      'puntaje': puntaje,
      'fecha': fecha.toIso8601String(),
      'tiempo_segundos': tiempoSegundos,
      'toques_invalidos': toquesInvalidos,
      'aperturas_instrucciones': aperturasInstrucciones,
      'monedas_obtenidas': monedasObtenidas,
    };
  }
}
