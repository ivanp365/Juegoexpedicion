import 'dart:async';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/tesoro_model.dart';
import '../../providers/game_provider.dart';
import '../../providers/logros_provider.dart';
import '../../providers/tesoros_provider.dart';
import 'tesoro_conseguido_screen.dart';
import '../../providers/audio_manager.dart';

// --- NUEVOS IMPORTS DE FIREBASE ---
import '../../services/device_id_service.dart';
import '../../services/firebase_service.dart';
import '../../models/partida.dart';

// --- NUEVA ANIMACIÓN DEL TÍTULO: FLOTACIÓN 3D Y ROTACIÓN SUAVE ---
class FloatingTitleAnimation extends StatefulWidget {
  final Widget child;
  const FloatingTitleAnimation({super.key, required this.child});

  @override
  State<FloatingTitleAnimation> createState() => _FloatingTitleAnimationState();
}

class _FloatingTitleAnimationState extends State<FloatingTitleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _moveAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    // Animación cíclica de 3 segundos
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat(reverse: true);

    // Movimiento vertical suave (flote de arriba a abajo)
    _moveAnimation = Tween<double>(begin: -5.0, end: 5.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine));
    // Rotación muy sutil para dar efecto de balanceo orgánico
    _rotateAnimation = Tween<double>(begin: -0.015, end: 0.015).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _moveAnimation.value),
          child: Transform.rotate(
            angle: _rotateAnimation.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

// --- ANIMACIÓN DEL RECUADRO CENTRAL: RESPLANDOR CADA 3 SEGUNDOS ---
class PeriodicGlowBox extends StatefulWidget {
  final Widget child;
  final BorderRadius borderRadius;

  const PeriodicGlowBox({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
  });

  @override
  State<PeriodicGlowBox> createState() => _PeriodicGlowBoxState();
}

class _PeriodicGlowBoxState extends State<PeriodicGlowBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _glowAnimation = Tween<double>(begin: 0.0, end: 24.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        _controller.forward().then((_) => _controller.reverse());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFF0B3)
                    .withValues(alpha: _glowAnimation.value > 0 ? 0.75 : 0.0),
                blurRadius: _glowAnimation.value,
                spreadRadius: _glowAnimation.value * 0.35,
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

// --- TARJETA DE CATEGORÍA: REBOTE ---
class BouncingCard extends StatefulWidget {
  final String imagePath;
  final VoidCallback onTap;

  const BouncingCard({super.key, required this.imagePath, required this.onTap});

  @override
  State<BouncingCard> createState() => _BouncingCardState();
}

class _BouncingCardState extends State<BouncingCard> {
  bool _isPressed = false;
  bool _pulse = false;

  void _handleTapUp() {
    setState(() {
      _isPressed = false;
      _pulse = true;
    });
    Future.delayed(const Duration(milliseconds: 140), () {
      if (mounted) setState(() => _pulse = false);
    });
    Future.delayed(const Duration(milliseconds: 260), widget.onTap);
  }

  @override
  Widget build(BuildContext context) {
    final scale = _isPressed ? 0.9 : (_pulse ? 1.14 : 1.0);
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => _handleTapUp(),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: scale,
        duration: Duration(milliseconds: _pulse ? 140 : 100),
        curve: _pulse ? Curves.easeOut : Curves.easeIn,
        child: Image.asset(widget.imagePath, fit: BoxFit.contain),
      ),
    );
  }
}

// --- PANTALLA PRINCIPAL ---
class TesorosCategoriaScreen extends ConsumerStatefulWidget {
  const TesorosCategoriaScreen({super.key});

  @override
  ConsumerState<TesorosCategoriaScreen> createState() =>
      _TesorosCategoriaScreenState();
}

// --- NUEVO: moneda de cada servicio ecosistémico (ilustraciones del diseñador) ---
const Map<String, String> _monedasPorRecurso = {
  'recursos_medicinales': 'monedaprovisionrecursosmedicinales',
  'alimentos': 'monedaprovisionalimentos',
  'materias_primas': 'monedaprovisionmateriasprimas',
  'energias_renovables': 'monedaprovisionenergiasrenovables',
  'agua_dulce': 'monedaprovisionsuministrodeaguadulce',
  'calidad_del_aire': 'monedaregulacionregulaciondealtacalidaddelaire',
  'recursos_ornamentales': 'monedaregulacionrecursosornamentales',
  'captura_de_carbono': 'monedaregulacioncapturadecarbono',
  'regulacion_del_clima': 'monedaregulacionregulaciondelcima',
  'calidad_del_agua': 'monedaregulacionregulaciondelacalidaddelagua',
  'riesgos_naturales': 'monedaregulacionmoderacionderiesgosnaturales',
  'control_erosion': 'monedaregulacioncontroldelaerosion',
  'fertilidad_del_suelo': 'monedaregulacionmantenimientodelafertilidaddelsuelo',
  'enfermedades_y_plagas': 'monedaregulacioncontrolnaturaldeenfermedadesyplagas',
  'polinizacion': 'monedaregulacionpolinizacion',
  'habitat': 'monedasoportehabitat',
  'diversidad_genetica': 'monedasoporteconservaciondeladiversidadgenetica',
  'ecoturismo': 'monedaculturalecoturismo',
  'recreacion': 'monedaculturalrecreacion',
  'valores_esteticos': 'monedaculturalvaloresesteticos',
  'cultural_y_patrimonio': 'monedaculturalidentidadculturalypatrimonio',
  'espirituales_y_religiosos': 'monedaculturalvaloresespiritualesyreligiosos',
  'ciencia_y_educacion': 'monedaculturalcienciayeducacion',
  'salud_y_bienestar': 'monedaculturalsaludfisicaybienestarmental',
};

String? _rutaMoneda(String recursoId) {
  final nombre = _monedasPorRecurso[recursoId];
  return nombre == null ? null : 'assets/images/tesoros/$nombre.webp';
}

// --- NUEVO: pantalla de "moneda conseguida" con animación ---
class _MonedaGanadaOverlay extends StatelessWidget {
  final String? rutaMoneda;
  final String nombreRecurso;
  final int monedas;
  final VoidCallback onContinuar;

  const _MonedaGanadaOverlay({
    required this.rutaMoneda,
    required this.nombreRecurso,
    required this.monedas,
    required this.onContinuar,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double lado = size.width * 0.70;
    const Color dorado = Color(0xFFFFE08A);
    final ruta = rutaMoneda;

    final Widget iconoRespaldo =
        Icon(Icons.stars_rounded, color: dorado, size: lado * 0.6);
    final Widget moneda = ruta == null
        ? iconoRespaldo
        : Image.asset(
            ruta,
            width: lado * 0.86,
            height: lado * 0.86,
            fit: BoxFit.contain,
            errorBuilder: (c, e, s) => iconoRespaldo,
          );

    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.82),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '¡MONEDA CONSEGUIDA!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: dorado,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                        color: Colors.black87,
                        blurRadius: 6,
                        offset: Offset(2, 2))
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(
                      begin: -0.6,
                      end: 0,
                      duration: 600.ms,
                      curve: Curves.easeOutBack),
              const SizedBox(height: 18),
              SizedBox(
                width: lado,
                height: lado,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Rayos de sol girando detrás de la moneda
                    Icon(Icons.wb_sunny_rounded,
                            size: lado, color: dorado.withValues(alpha: 0.30))
                        .animate(onPlay: (c) => c.repeat())
                        .rotate(begin: 0, end: 1, duration: 9.seconds),
                    // Halo que respira
                    Container(
                      width: lado * 0.9,
                      height: lado * 0.9,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          dorado.withValues(alpha: 0.85),
                          dorado.withValues(alpha: 0.0),
                        ]),
                      ),
                    )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scaleXY(
                            begin: 0.85,
                            end: 1.1,
                            duration: 900.ms,
                            curve: Curves.easeInOut),
                    // La moneda: entra girando y creciendo, brilla y flota
                    moneda
                        .animate()
                        .scaleXY(
                            begin: 0,
                            end: 1,
                            duration: 900.ms,
                            curve: Curves.elasticOut)
                        .rotate(
                            begin: -1,
                            end: 0,
                            duration: 900.ms,
                            curve: Curves.easeOutCubic)
                        .then(delay: 100.ms)
                        .shimmer(duration: 1200.ms, color: Colors.white70)
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .moveY(
                            begin: -5,
                            end: 5,
                            duration: 1400.ms,
                            curve: Curves.easeInOut),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  nombreRecurso,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ).animate().fadeIn(delay: 700.ms, duration: 400.ms),
              const SizedBox(height: 4),
              const Text(
                '¡Lo clasificaste bien!',
                style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
              ).animate().fadeIn(delay: 900.ms, duration: 400.ms),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF5C3A1E),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: dorado, width: 2.5),
                ),
                child: Text(
                  '+$monedas Hojas Doradas',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w900),
                ),
              )
                  .animate()
                  .fadeIn(delay: 1100.ms, duration: 400.ms)
                  .scaleXY(
                      begin: 0.6,
                      end: 1,
                      delay: 1100.ms,
                      duration: 500.ms,
                      curve: Curves.easeOutBack),
              const SizedBox(height: 18),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6FCB4B),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: onContinuar,
                child: const Text('CONTINUAR',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16)),
              ).animate().fadeIn(delay: 1500.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _TesorosCategoriaScreenState
    extends ConsumerState<TesorosCategoriaScreen> {
  static const Map<String, String> _nombresRecursos = {
    'recursos_medicinales': 'Recursos medicinales',
    'alimentos': 'Alimentos',
    'materias_primas': 'Materias primas',
    'energias_renovables': 'Energías renovables',
    'agua_dulce': 'Suministro de agua dulce',
    'calidad_del_aire': 'Regulación de la calidad del aire',
    'recursos_ornamentales': 'Recursos ornamentales',
    'captura_de_carbono': 'Captura de carbono',
    'regulacion_del_clima': 'Regulación del clima',
    'calidad_del_agua': 'Regulación de la calidad del agua',
    'riesgos_naturales': 'Moderación de riesgos naturales',
    'control_erosion': 'Control de la erosión',
    'fertilidad_del_suelo': 'Mantenimiento de la fertilidad del suelo',
    'enfermedades_y_plagas': 'Control natural de plagas',
    'polinizacion': 'Polinización',
    'habitat': 'Hábitat',
    'diversidad_genetica': 'Conservación genética',
    'ecoturismo': 'Ecoturismo',
    'recreacion': 'Recreación',
    'valores_esteticos': 'Valores estéticos',
    'cultural_y_patrimonio': 'Identidad y patrimonio',
    'espirituales_y_religiosos': 'Valores espirituales',
    'ciencia_y_educacion': 'Ciencia y educación',
    'salud_y_bienestar': 'Salud y bienestar',
  };

  // --- Telemetría de la misión actual ---
  DateTime? _inicioMision;
  int _toquesInvalidos = 0;

  // --- NUEVO: control de la moneda ganada ---
  final ConfettiController _confetti =
      ConfettiController(duration: const Duration(seconds: 2));
  bool _mostrandoMoneda = false;
  bool _procesando = false;

  @override
  void initState() {
    super.initState();
    // Cada misión se abre en una instancia nueva de esta pantalla,
    // así que el cronómetro y el contador de errores arrancan limpios aquí.
    _inicioMision = DateTime.now();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  void _continuar() {
    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const TesoroConseguidoScreen()));
  }

  void _elegir(BuildContext context, TesoroMision mision,
      CategoriaEcosistemica elegida) async {
    if (_procesando) return; // evita doble registro por toques repetidos
    if (elegida == mision.categoria) {
      _procesando = true;
      AudioManager.playSfx('correct.wav');
      final actuales = ref.read(tesorosDescubiertosProvider);
      if (!actuales.contains(mision.id)) {
        ref.read(tesorosDescubiertosProvider.notifier).state = [
          ...actuales,
          mision.id
        ];
      }
      AudioManager.playSfx('coin.wav');
      ref.read(coinsProvider.notifier).state += 15;
      ref
          .read(logrosProvider.notifier)
          .actualizarMonedasActuales(ref.read(coinsProvider));

      // --- REGISTRO SILENCIOSO EN FIREBASE ---
      try {
        final deviceId = await DeviceIdService.getId();
        final tiempoSegundos = _inicioMision != null
            ? DateTime.now().difference(_inicioMision!).inSeconds
            : 0;
        final partida = Partida(
          idJugador: deviceId,
          minijuego: 'Tesoros Ambientales',
          puntaje: 1, // 1 tesoro clasificado correctamente
          fecha: DateTime.now(),
          tiempoSegundos: tiempoSegundos,
          toquesInvalidos: _toquesInvalidos,
          monedasObtenidas: 15,
        );
        FirebaseService.registrarPartida(partida);
      } catch (e) {
        debugPrint('[Firebase] Error al registrar partida: $e');
      }
      // ----------------------------------------

      if (!mounted) return;
      // NUEVO: en vez de saltar directo, se muestra la moneda ganada
      setState(() => _mostrandoMoneda = true);
      _confetti.play();
    } else {
      AudioManager.playSfx('incorrect.mp3');
      setState(() => _toquesInvalidos++); // categoría equivocada
      _mostrarError(context, mision);
    }
  }

  // --- NUEVO: recuadro de error (sin monedas) ---
  void _mostrarError(BuildContext context, TesoroMision mision) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8EC),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFD84315), width: 4),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black45, blurRadius: 16, offset: Offset(0, 6)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xFFD84315)),
                child: const Icon(Icons.close_rounded,
                    color: Colors.white, size: 46),
              )
                  .animate()
                  .scaleXY(
                      begin: 0.3,
                      end: 1.0,
                      duration: 450.ms,
                      curve: Curves.easeOutBack)
                  .then()
                  .shake(hz: 6, duration: 500.ms),
              const SizedBox(height: 12),
              const Text('Casi...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xFF5C3A1E),
                      fontWeight: FontWeight.w900,
                      fontSize: 24)),
              const SizedBox(height: 8),
              Text(
                'Este tesoro en realidad es un servicio de ${mision.categoria.nombre}.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFF3E2712),
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              const Text('Esta vez no ganas monedas. ¡Inténtalo de nuevo!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFB84A00),
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 14),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD98E41),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20))),
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Entendido',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 200.ms).shake(hz: 4, duration: 400.ms),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mision = ref.watch(misionActualProvider);
    final coins = ref.watch(coinsProvider);

    if (mision == null) return const Scaffold(body: SizedBox.shrink());

    final nombreArchivo = mision.recursoId;
    final nombreRecurso =
        _nombresRecursos[nombreArchivo] ?? mision.nombreTesoro;
    final size = MediaQuery.of(context).size;
    final scale = size.width / 400;

    // Si el texto es mayor a 20 caracteres, es considerado largo.
    final bool isLongText = nombreRecurso.length > 20;
    final double textFontSize = isLongText ? 12.0 * scale : 15.0 * scale;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        width: size.width,
        height: size.height,
        child: Stack(
          children: [
            // 1. FONDO PANTALLA COMPLETA
            Image.asset('assets/images/fondo_categoria.webp',
                fit: BoxFit.fill, width: size.width, height: size.height),

            // 2. TÍTULO CON FLOTACIÓN 3D
            Positioned(
              top: size.height * 0.12,
              left: size.width * 0.10,
              right: size.width * 0.10,
              height: size.height * 0.15,
              child: FloatingTitleAnimation(
                child: Image.asset('assets/images/titulo_pregunta.webp',
                    fit: BoxFit.contain),
              ),
            ),

            // 3. CUADRO DE MADERA Y RECURSO
            Positioned(
              top: size.height * 0.28,
              left: size.width * 0.15,
              right: size.width * 0.15,
              height: size.height * 0.24,
              child: PeriodicGlowBox(
                borderRadius: BorderRadius.circular(18),
                child: LayoutBuilder(
                  builder: (context, marco) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset('assets/images/marco_tesoro.webp',
                            fit: BoxFit.fill,
                            width: double.infinity,
                            height: double.infinity),
                        Positioned(
                          top: marco.maxHeight * 0.09,
                          bottom: marco.maxHeight * 0.26,
                          child: Image.asset(
                            'assets/images/tesoros/$nombreArchivo.webp',
                            fit: BoxFit.contain,
                            errorBuilder: (c, e, s) => const Icon(Icons.park,
                                color: Colors.green, size: 60),
                          ),
                        ),
                        Positioned(
                          bottom: marco.maxHeight * 0.205 - 6,
                          left: marco.maxWidth * 0.10,
                          right: marco.maxWidth * 0.10,
                          child: Center(
                            child: Text(
                              nombreRecurso,
                              textAlign: TextAlign.center,
                              maxLines: isLongText ? 2 : 1,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: textFontSize,
                                  height: 1.05,
                                  fontWeight: FontWeight.w900,
                                  shadows: const [
                                    Shadow(
                                        color: Colors.black54,
                                        offset: Offset(1.5, 1.5),
                                        blurRadius: 2)
                                  ]),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // 4. TARJETAS DE CATEGORÍAS
            Positioned(
              top: size.height * 0.565,
              left: size.width * 0.10,
              width: size.width * 0.34,
              child: BouncingCard(
                imagePath: 'assets/images/cat_provision.webp',
                onTap: () =>
                    _elegir(context, mision, CategoriaEcosistemica.provision),
              ),
            ),
            Positioned(
              top: size.height * 0.565,
              right: size.width * 0.10,
              width: size.width * 0.34,
              child: BouncingCard(
                imagePath: 'assets/images/cat_regulacion.webp',
                onTap: () => _elegir(
                    context, mision, CategoriaEcosistemica.regulacion),
              ),
            ),
            Positioned(
              top: size.height * 0.695,
              left: size.width * 0.10,
              width: size.width * 0.34,
              child: BouncingCard(
                imagePath: 'assets/images/cat_soporte.webp',
                onTap: () =>
                    _elegir(context, mision, CategoriaEcosistemica.soporte),
              ),
            ),
            Positioned(
              top: size.height * 0.695,
              right: size.width * 0.10,
              width: size.width * 0.34,
              child: BouncingCard(
                imagePath: 'assets/images/cat_cultural.webp',
                onTap: () =>
                    _elegir(context, mision, CategoriaEcosistemica.cultural),
              ),
            ),

            // 5. BARRA SUPERIOR
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Image.asset('assets/images/botonatras.webp',
                        width: 65, height: 65),
                  ),
                  Container(
                    height: 48,
                    width: 140,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage('assets/images/coin_bg.webp'),
                          fit: BoxFit.contain),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 35),
                    child: Text(
                      '$coins',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            // 6. NUEVO: MONEDA GANADA + CONFETI (encima de todo)
            if (_mostrandoMoneda)
              _MonedaGanadaOverlay(
                rutaMoneda: _rutaMoneda(nombreArchivo),
                nombreRecurso: nombreRecurso,
                monedas: 15,
                onContinuar: _continuar,
              ),
            if (_mostrandoMoneda)
              IgnorePointer(
                child: Align(
                  alignment: Alignment.center,
                  child: ConfettiWidget(
                    confettiController: _confetti,
                    blastDirectionality: BlastDirectionality.explosive,
                    shouldLoop: false,
                    emissionFrequency: 0.05,
                    numberOfParticles: 30,
                    gravity: 0.25,
                    colors: const [
                      Color(0xFFFFD54F),
                      Color(0xFF6FCB4B),
                      Color(0xFFD98E41),
                      Colors.white,
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}