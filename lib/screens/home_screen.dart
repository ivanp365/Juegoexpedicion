import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/game_provider.dart';
import '../providers/audio_manager.dart';
import '../providers/logros_provider.dart';
import '../widgets/bgm_scope.dart';
import '../widgets/bottom_menu_bar.dart';
import 'clasificacion_screen.dart';
import 'lombricarrera_modo_screen.dart';
import 'tesoros/tesoros_nivel_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // --- NUEVO: infografías (máx. 4 premios de 100 hojas doradas) ---
  bool _viendoInfografia = false;

  Future<void> _verInfografia() async {
    if (_viendoInfografia) return; // evita abrir dos a la vez
    _viendoInfografia = true;

    final vistas = ref.read(infografiasVistasProvider);
    final total = _infografiasLombricarrera.length;
    final indice = vistas % total; // después de las 4, vuelve a empezar
    final premia = vistas < total; // solo los primeros 4 clics dan monedas

    if (premia) {
      ref.read(coinsProvider.notifier).state += 100;
      ref
          .read(logrosProvider.notifier)
          .actualizarMonedasActuales(ref.read(coinsProvider));
    }
    ref.read(infografiasVistasProvider.notifier).state = vistas + 1;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black87,
      builder: (dialogContext) => PopScope(
        canPop: false, // el botón atrás no cierra la infografía
        child: _VisorInfografia(
          ruta: _infografiasLombricarrera[indice],
          numero: indice + 1,
          total: total,
          premio: premia ? 100 : 0,
          segundos: 15,
          onTerminar: () {
            if (Navigator.of(dialogContext).canPop()) {
              Navigator.of(dialogContext).pop();
            }
          },
        ),
      ),
    );
    _viendoInfografia = false;
  }

  @override
  Widget build(BuildContext context) {
    return BgmScope(mode: BgmMode.home, child: Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/Fondohome.webp', fit: BoxFit.cover),
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                children: [
                  const _TopBar(),
                  const Spacer(flex: 1),
                  Expanded(
                    flex: 8,
                    child: Image.asset(
                            'assets/images/letreroexpedicionambiental.webp',
                            fit: BoxFit.contain)
                        .animate(
                            onPlay: (controller) =>
                                controller.repeat(reverse: true))
                        .moveY(
                            begin: -6,
                            end: 6,
                            duration: 2500.ms,
                            curve: Curves.easeInOutSine),
                  ),
                  const Spacer(flex: 1),
                  Expanded(
                    flex: 11,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _GameCard(
                          image: 'assets/images/cardclasificaton.webp',
                          delay: 0,
                          onTap: () {
                            AudioManager.playSfx('button_click.wav');
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => const ClasificacionScreen()),
                            );
                          },
                        ),
                        _GameCard(
                          image: 'assets/images/cardlombricarrera1.webp',
                          delay: 150,
                          onTap: () {
                            AudioManager.playSfx('button_click.wav');
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => const LombricarreraModoScreen()),
                            );
                          },
                        ),
                        _GameCard(
                          image: 'assets/images/cardtesorosambientales.webp',
                          delay: 300,
                          onTap: () {
                            AudioManager.playSfx('button_click.wav');
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => const TesorosNivelScreen()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 1),
                  _BotonInfografias(onTap: _verInfografia),
                  const SizedBox(height: 6),
                  const BottomMenuBar(juegoActual: ContextoJuego.home),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coins = ref.watch(coinsProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 48,
          width: 140,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/coin_bg.webp'),
              fit: BoxFit.contain,
            ),
          ),
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 35),
          child: Text(
            '$coins',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
      ],
    );
  }
}

class _GameCard extends StatefulWidget {
  final String image;
  final int delay;
  final VoidCallback onTap;

  const _GameCard(
      {required this.image, required this.delay, required this.onTap});

  @override
  State<_GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<_GameCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.90 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Image.asset(widget.image, fit: BoxFit.contain)
                .animate()
                .fadeIn(delay: widget.delay.ms, duration: 600.ms)
                .slideY(
                    begin: 0.15,
                    end: 0,
                    delay: widget.delay.ms,
                    curve: Curves.easeOutBack),
          ),
        ),
      ),
    );
  }
}

// --- NUEVO: infografías de LombriCarrera (se muestran en este orden) ---
const List<String> _infografiasLombricarrera = [
  'assets/images/infografia_1.webp',
  'assets/images/infografia_2.webp',
  'assets/images/infografia_3.webp',
  'assets/images/infografia_4.webp',
];

class _VisorInfografia extends StatelessWidget {
  final String ruta;
  final int numero;
  final int total;
  final int premio;
  final int segundos;
  final VoidCallback onTerminar;

  const _VisorInfografia({
    required this.ruta,
    required this.numero,
    required this.total,
    required this.premio,
    required this.segundos,
    required this.onTerminar,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Infografía $numero de $total',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w900)),
              if (premio > 0)
                Text('+$premio hojas doradas',
                    style: const TextStyle(
                        color: Color(0xFFFFE08A),
                        fontSize: 14,
                        fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 8),
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                ruta,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                    Icons.image_not_supported,
                    size: 60,
                    color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Cuenta regresiva sin auto-cierre
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 1.0, end: 0.0),
            duration: Duration(seconds: segundos),
            builder: (context, valor, _) {
              if (valor > 0.0) {
                return Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: valor,
                        minHeight: 8,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF6FCB4B)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('${(valor * segundos).ceil()} s',
                        style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                );
              } else {
                // Cuando el contador llega a 0, aparece el botón "Continuar"
                return ElevatedButton(
                  onPressed: onTerminar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6FCB4B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continuar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
class _BotonInfografias extends StatefulWidget {
  final VoidCallback onTap;
  const _BotonInfografias({required this.onTap});

  @override
  State<_BotonInfografias> createState() => _BotonInfografiasState();
}

class _BotonInfografiasState extends State<_BotonInfografias> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap, // sin sonido a propósito
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Image.asset('assets/images/verinfografias.webp',
            height: 75, fit: BoxFit.contain),
      ),
    );
  }
}