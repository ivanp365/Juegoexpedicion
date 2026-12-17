import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/game_provider.dart';
import '../../providers/tesoros_provider.dart';
import 'tesoros_exploracion_screen.dart';
import '../../providers/audio_manager.dart';

class TesorosMisionScreen extends ConsumerWidget {
  const TesorosMisionScreen({super.key});

  static const double _designWidth = 1000;
  static const double _designHeight = 1575;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mision = ref.watch(misionActualProvider);
    final coins = ref.watch(coinsProvider);

    if (mision == null) {
      return Scaffold(body: Center(child: TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Volver al mapa'))));
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.fill,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: _designWidth,
                height: _designHeight,
                child: Builder(
                  builder: (context) {
                    const w = _designWidth;
                    const h = _designHeight;
                    return Stack(
                      children: [
                        // 1. FONDO CON EL NIÑO Y LA CASCADA
                        Positioned.fill(
                          child: Image.asset('assets/images/aencuentratesoro.webp', fit: BoxFit.fill),
                        ),
                        
                        // 2. LETRERO SUPERIOR ANIMADO CON BRILLO (Sin texto superpuesto)
                        Positioned(
                          top: h * 0.08, 
                          left: w * 0.05, 
                          right: w * 0.05, 
                          height: h * 0.38,
                          child: Image.asset('assets/images/aletreroencuentratesoro.webp', fit: BoxFit.contain)
                            // Animación de entrada
                            .animate().slideY(begin: -0.2, end: 0, duration: 600.ms, curve: Curves.easeOutBack)
                            // Animación cíclica de brillo
                            .animate(onPlay: (c) => c.repeat())
                            .shimmer(delay: 2500.ms, duration: 1500.ms, color: Colors.white54),
                        ),

                        // 3. GLOBO DE DIÁLOGO PARA LA PISTA
                        Positioned(
                          top: h * 0.48, 
                          left: w * 0.48, 
                          right: w * 0.06,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEAC0),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                                bottomRight: Radius.circular(30),
                                bottomLeft: Radius.circular(5),
                              ),
                              border: Border.all(color: const Color(0xFF8B5A2B), width: 4),
                              boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(0, 4))],
                            ),
                            child: Text(
                              "Pista: ${mision.pista}", 
                              style: const TextStyle(
                                color: Color(0xFF5C3A1E), 
                                fontSize: 26, 
                                fontWeight: FontWeight.w800,
                                height: 1.2
                              ),
                            ),
                          ).animate().scaleXY(begin: 0, end: 1, delay: 400.ms, duration: 500.ms, curve: Curves.easeOutBack),
                        ),

                        // 4. BOTÓN "BUSCAR TESORO" ANIMADO
                        Positioned(
                          bottom: h * 0.05, 
                          left: w * 0.18, 
                          right: w * 0.18, 
                          height: h * 0.12,
                          child: GestureDetector(
                            onTap: () {
                              AudioManager.playSfx('button_click.wav');
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(builder: (_) => const TesorosExploracionScreen()),
                              );
                            },
                            child: Image.asset('assets/images/abotonenceuntratesoro.webp', fit: BoxFit.contain)
                              .animate(onPlay: (c) => c.repeat(reverse: true))
                              .scaleXY(begin: 1.0, end: 1.05, duration: 800.ms, curve: Curves.easeInOut),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          
          // 5. BARRA SUPERIOR AISLADA (SafeArea)
          Positioned(
            top: 0, left: 0, right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        AudioManager.playSfx('button_back.wav');
                        Navigator.of(context).pop();
                      },
                      child: Image.asset('assets/images/botonatras.webp', width: 65, height: 65)
                        .animate().scaleXY(begin: 0.8, end: 1.0, duration: 400.ms),
                    ),
                    Container(
                      height: 48, width: 140,
                      decoration: const BoxDecoration(
                        image: DecorationImage(image: AssetImage('assets/images/coin_bg.webp'), fit: BoxFit.contain),
                      ),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 35),
                      child: Text('$coins', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}