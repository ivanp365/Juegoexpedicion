import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/jugador.dart';
import '../models/partida.dart';

class FirebaseService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Guarda o actualiza el nombre del niño y su ID
  static Future<void> registrarJugador(Jugador jugador) async {
    try {
      await _db.collection('jugadores').doc(jugador.id).set(
          jugador.toMap(),
          SetOptions(
              merge:
                  true) // merge: true evita borrar datos si el niño cambia de nombre
          );
    } catch (e) {
      debugPrint('[FirebaseService] Error al registrar jugador: $e');
    }
  }

  // Guarda cada intento en los minijuegos
  static Future<void> registrarPartida(Partida partida) async {
    try {
      await _db.collection('partidas').add(partida.toMap());
    } catch (e) {
      debugPrint('[FirebaseService] Error al registrar partida: $e');
    }
  }
}
