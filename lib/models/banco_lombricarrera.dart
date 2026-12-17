import 'pregunta_lombricarrera.dart';

/// ============================================================
/// BANCO DE PREGUNTAS - LOMBRICARRERA (preguntas oficiales)
/// Nivel 1: 24 preguntas | Nivel 2: 23 preguntas
/// Los 4 colores (verde/azul/amarillo/morado) controlan qué ícono
/// de categoría se muestra en el dado — mantenlos así:
///   verde = Lombricultura | azul = Cuidado
///   amarillo = Reciclaje  | morado = Reto Lombri
/// ============================================================

final List<PreguntaLombri> bancoLombricarreraNivel1 = [
  // 1
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué es una lombricompostera?',
    opciones: ['Un cultivo', 'Un sistema de compostaje', 'Un vivero', 'Un estanque'],
    indiceCorrecto: 1,
    retroalimentacion: 'Es un sistema que utiliza lombrices para transformar residuos orgánicos en abono.',
  ),
  // 2
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Qué residuo se puede agregar?',
    opciones: ['Plástico', 'Vidrio', 'Frutas', 'Metal'],
    indiceCorrecto: 2,
    retroalimentacion: 'Las frutas son residuos orgánicos que pueden ser aprovechados por las lombrices.',
  ),
  // 3
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué animal se usa en el lombricompost?',
    opciones: ['Abeja', 'Lombriz', 'Gallina', 'Pez'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las lombrices son las encargadas de ayudar a transformar la materia orgánica.',
  ),
  // 4
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué se debe controlar?',
    opciones: ['Humedad', 'Color', 'Tamaño', 'Ruido'],
    indiceCorrecto: 0,
    retroalimentacion: 'Mantener una humedad adecuada permite que las lombrices puedan desarrollarse correctamente.',
  ),
  // 5
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué debe evitarse en el lombricompost?',
    opciones: ['Frutas', 'Verduras', 'Plagas', 'Café'],
    indiceCorrecto: 2,
    retroalimentacion: 'Las plagas pueden afectar el proceso y disminuir la producción del lombricompost.',
  ),
  // 6
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué se obtiene mediante el proceso de lombricompostaje?',
    opciones: ['Arena', 'Agua potable', 'Humus y té de lombriz', 'Tierra'],
    indiceCorrecto: 2,
    retroalimentacion: 'El proceso permite obtener productos orgánicos útiles para mejorar el suelo y las plantas.',
  ),
  // 8
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Cuál es el propósito principal de utilizar lombrices en la lombricompostera?',
    opciones: ['Producir agua', 'Reciclar materia orgánica', 'Eliminar la tierra', 'Cultivar plantas directamente'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las lombrices ayudan a aprovechar y transformar los residuos orgánicos.',
  ),
  // 9
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar bolsitas de aromáticas?',
    opciones: ['Sí', 'No', 'Solo algunas', 'Nunca'],
    indiceCorrecto: 0,
    retroalimentacion: 'Las bolsitas de aromáticas pueden incorporarse al proceso según el material que contengan.',
  ),
  // 10
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar restos de sacapuntas?',
    opciones: ['Sí', 'No', 'Solo madera', 'Solo plástico'],
    indiceCorrecto: 0,
    retroalimentacion: 'Los restos indicados en el material pueden incorporarse al lombricompostaje.',
  ),
  // 11
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar restos de poda?',
    opciones: ['Sí', 'No', 'Sólo secos', 'Solo húmedos'],
    indiceCorrecto: 0,
    retroalimentacion: 'Los restos de poda son materia orgánica que puede aprovecharse en la lombricompostera.',
  ),
  // 12
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Cuál de estos productos NO debe agregarse a la lombricompostera?',
    opciones: ['Verduras', 'Frutas', 'Carnes', 'Restos de poda'],
    indiceCorrecto: 2,
    retroalimentacion: 'La carne debe evitarse porque puede generar problemas y atraer organismos no deseados.',
  ),
  // 13
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar productos lácteos?',
    opciones: ['Sí', 'No', 'Solo leche', 'Solo queso'],
    indiceCorrecto: 1,
    retroalimentacion: 'Los productos lácteos no se recomiendan en la lombricompostera.',
  ),
  // 14
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Qué tipo de papel NO es apto?',
    opciones: ['Papel reciclado', 'Papel metalizado', 'Papel periódico', 'Papel blanco'],
    indiceCorrecto: 1,
    retroalimentacion: 'El papel metalizado no es adecuado para este proceso.',
  ),
  // 15
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar cítricos?',
    opciones: ['Sí', 'No', 'Solo en menor cantidad', 'Sólo las cáscaras'],
    indiceCorrecto: 1,
    retroalimentacion: 'Los cítricos deben evitarse en la lombricompostera porque acidifican el entorno y dañan la piel de las lombrices.',
  ),
  // 16
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Se pueden agregar plantas enfermas?',
    opciones: ['Sí', 'No', 'En menor cantidad', 'Solo sus hojas'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las plantas enfermas no deben incorporarse para evitar contaminar todo el abono final.',
  ),
  // 19
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿A qué es sensible la lombriz?',
    opciones: ['Al agua', 'A la luz', 'Al frío', 'Al suelo'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las lombrices son sensibles a la luz, ya que carecen de defensas, por lo que necesitan condiciones protegidas.',
  ),
  // 20
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué se recomienda hacer con la lombricompostera para proteger las lombrices de la luz?',
    opciones: ['Dejarla abierta', 'Mantenerla cubierta', 'Ponerla al sol', 'Vaciarla'],
    indiceCorrecto: 1,
    retroalimentacion: 'Cubrir la lombricompostera ayuda a proteger las lombrices de la exposición a la luz.',
  ),
  // 25
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué se debe hacer para proteger el lombricompost de las plagas?',
    opciones: ['Alimentarlas', 'Proteger el compostador', 'Aumentar la humedad', 'Exponerlo al sol'],
    indiceCorrecto: 1,
    retroalimentacion: 'Proteger el compostador ayuda a evitar la entrada y proliferación de plagas.',
  ),
  // 26
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué efecto tienen las plagas sobre las lombrices?',
    opciones: ['Aumentan su producción', 'Disminuyen su producción', 'Las alimentan', 'Las reproducen'],
    indiceCorrecto: 1,
    retroalimentacion: 'La presencia de plagas puede afectar a las lombrices y reducir su producción.',
  ),
  // 27
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué plagas pueden aparecer en la lombricompostera?',
    opciones: ['Ratones, moscas y hormigas', 'Abejas, mariposas y lombrices', 'Peces y aves', 'Conejos y gatos'],
    indiceCorrecto: 0,
    retroalimentacion: 'Estos organismos pueden aparecer cuando las condiciones del compostador no son adecuadas.',
  ),
  // 28
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué tipo de organismo es la lombriz?',
    opciones: ['Anaerobio', 'Aerobio', 'Acuático', 'Fotosintético'],
    indiceCorrecto: 1,
    retroalimentacion: 'La lombriz necesita oxígeno para realizar adecuadamente sus funciones.',
  ),
  // 31
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué proceso es importante porque la lombriz es un organismo aerobio?',
    opciones: ['Congelación', 'Aireación', 'Evaporación', 'Fermentación'],
    indiceCorrecto: 1,
    retroalimentacion: 'La aireación proporciona el oxígeno que las lombrices necesitan.',
  ),
  // 37
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué mejora el lombricompost en el suelo?',
    opciones: ['La salinidad', 'La fertilidad', 'La contaminación', 'La acidez'],
    indiceCorrecto: 1,
    retroalimentacion: 'El lombricompost mejora la fertilidad del suelo al aportar nutrientes de liberación lenta, materia orgánica y microorganismos benéficos.',
  ),
  // 38
  const PreguntaLombri(
    categoria: 'Lombricultura', color: 'verde',
    texto: '¿Qué proporciona el lombricompost a las plantas?',
    opciones: ['Nutrientes', 'Plagas', 'Metales', 'Residuos'],
    indiceCorrecto: 0,
    retroalimentacion: 'El lombricompost aporta nutrientes que pueden ser aprovechados por las plantas.',
  ),
];

final List<PreguntaLombri> bancoLombricarreraNivel2 = [
  // 7
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Cuál de los siguientes materiales se necesita para construir una lombricompostera?',
    opciones: ['Dos tarros vacíos de pintura', 'Botellas de vidrio', 'Bolsas plásticas', 'Cajas de cartón'],
    indiceCorrecto: 0,
    retroalimentacion: 'Estos recipientes pueden utilizarse para construir una lombricompostera.',
  ),
  // 17
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Las cáscaras de frutos secos pueden agregarse?',
    opciones: ['Sí, en menor cantidad', 'No', 'Solo en grandes cantidades', 'Nunca'],
    indiceCorrecto: 0,
    retroalimentacion: 'Se pueden agregar, pero en cantidades pequeñas porque es un material muy denso que altera el equilibrio de la compostera si se añade en exceso.',
  ),
  // 18
  const PreguntaLombri(
    categoria: 'Reciclaje', color: 'amarillo',
    texto: '¿Qué debe hacerse con algunos residuos como cebolla, ajo y cenizas?',
    opciones: ['Eliminarlos siempre', 'Agregarlos en menor cantidad', 'Agregarlos en grandes cantidades', 'Quemarlos'],
    indiceCorrecto: 1,
    retroalimentacion: 'Estos residuos pueden incorporarse en pequeñas cantidades porque pueden intoxicar a las lombrices o alterar el equilibrio del sistema.',
  ),
  // 21
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Entre qué porcentajes debe mantenerse la humedad del sustrato?',
    opciones: ['10 y 20 %', '20 y 30 %', '40 y 60 %', '70 y 90 %'],
    indiceCorrecto: 2,
    retroalimentacion: 'Este rango de humedad es el recomendado para mantener condiciones adecuadas.',
  ),
  // 22
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Cuál es el nivel máximo de humedad recomendado?',
    opciones: ['40 %', '50 %', '60 %', '80 %'],
    indiceCorrecto: 2,
    retroalimentacion: 'El 60 % corresponde al límite máximo indicado para la humedad; el exceso de agua satura el sustrato.',
  ),
  // 23
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Cuál es el nivel mínimo de humedad recomendado?',
    opciones: ['20 %', '30 %', '40 %', '60 %'],
    indiceCorrecto: 2,
    retroalimentacion: 'Por debajo del 40 % de humedad, el sustrato seco absorbe el agua interna de las lombrices, deshidratándolas por ósmosis.',
  ),
  // 24
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué rango de pH se recomienda mantener?',
    opciones: ['2,5–4,5', '4,5–6,0', '6,5–7,5', '8,0–10,0'],
    indiceCorrecto: 2,
    retroalimentacion: 'Este rango de pH mantiene el equilibrio neutro que protege la piel de las lombrices de quemaduras y permite que las bacterias descompongan su alimento.',
  ),
  // 29
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Por qué es necesario remover la materia orgánica?',
    opciones: ['Para aumentar la luz', 'Para favorecer la aireación', 'Para eliminar las lombrices', 'Para reducir el pH'],
    indiceCorrecto: 1,
    retroalimentacion: 'Remover el material ayuda a mantener la aireación necesaria para las lombrices.',
  ),
  // 30
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Cada cuánto se debe remover la materia orgánica?',
    opciones: ['Cada día', 'Cada 3 días', 'Cada 7 días', 'Cada mes'],
    indiceCorrecto: 2,
    retroalimentacion: 'La remoción semanal favorece las condiciones de aireación del material.',
  ),
  // 32
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Cuál es la temperatura ideal para el lombricompost?',
    opciones: ['5–10 °C', '10–15 °C', '15–24 °C', '25–35 °C'],
    indiceCorrecto: 2,
    retroalimentacion: 'Entre 15 °C y 25 °C se optimiza el metabolismo de las lombrices para su alimentación y reproducción sin estrés térmico.',
  ),
  // 33
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿A qué debe acercarse la temperatura ideal?',
    opciones: ['A la temperatura corporal de la lombriz', 'A la temperatura del agua', 'A la temperatura exterior', 'A la temperatura del aire'],
    indiceCorrecto: 0,
    retroalimentacion: 'Mantener una temperatura cercana a la corporal favorece las condiciones adecuadas para la lombriz.',
  ),
  // 34
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Cuándo se debe capturar la lombriz?',
    opciones: ['Antes de agregar materia orgánica', 'Cuando el material orgánico se ha convertido en humus', 'Cuando aumenta la temperatura', 'Cada siete días'],
    indiceCorrecto: 1,
    retroalimentacion: 'La captura se realiza cuando el material ya se ha transformado en humus.',
  ),
  // 35
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué se debe revisar antes de capturar la lombriz?',
    opciones: ['Que el sustrato esté de color oscuro', 'Que esté completamente seco', 'Que tenga mucha luz', 'Que tenga plagas'],
    indiceCorrecto: 0,
    retroalimentacion: 'El color oscuro es una señal indicada para identificar que el sustrato está listo.',
  ),
  // 36
  const PreguntaLombri(
    categoria: 'Cuidado', color: 'azul',
    texto: '¿Qué color debe tener el sustrato cuando esté listo?',
    opciones: ['Blanco', 'Verde', 'Oscuro', 'Amarillo'],
    indiceCorrecto: 2,
    retroalimentacion: 'El sustrato oscuro indica que el material ha alcanzado la condición señalada para estar listo.',
  ),
  // 39
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Cómo son los nutrientes que aporta este fertilizante natural?',
    opciones: ['De liberación rápida', 'De liberación lenta', 'Artificiales', 'Tóxicos'],
    indiceCorrecto: 1,
    retroalimentacion: 'Los nutrientes se liberan progresivamente, proporcionando disponibilidad durante un periodo más prolongado.',
  ),
  // 40
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Qué hormona estimula el crecimiento vegetal?',
    opciones: ['Etileno', 'Auxinas', 'Citocininas', 'Giberelinas'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las auxinas están relacionadas con la estimulación del crecimiento vegetal.',
  ),
  // 41
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Qué función cumplen las auxinas?',
    opciones: ['Maduran el fruto', 'Estimulan el crecimiento vegetal', 'Regulan el agua', 'Mejoran la fotosíntesis'],
    indiceCorrecto: 1,
    retroalimentacion: 'Su función señalada es favorecer el crecimiento de las plantas.',
  ),
  // 42
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Qué regulan las citocininas?',
    opciones: ['La formación y desarrollo del tallo', 'La maduración del fruto', 'La absorción de agua', 'La fertilidad del suelo'],
    indiceCorrecto: 0,
    retroalimentacion: 'Las citocininas participan en la formación y desarrollo del tallo según el material.',
  ),
  // 43
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Qué hormona está relacionada con la maduración del fruto?',
    opciones: ['Auxina', 'Citocinina', 'Etileno', 'Giberelina'],
    indiceCorrecto: 2,
    retroalimentacion: 'El etileno está relacionado con el proceso de maduración de los frutos.',
  ),
  // 44
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Qué hormona participa en la germinación?',
    opciones: ['Etileno', 'Giberelinas', 'Auxinas', 'Citocininas'],
    indiceCorrecto: 1,
    retroalimentacion: 'Las giberelinas participan en procesos relacionados con la germinación.',
  ),
  // 45
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Cuál es la función del nitrógeno según la infografía?',
    opciones: ['Es el motor del crecimiento de la planta', 'Madura los frutos', 'Regula el tallo', 'Aumenta la humedad'],
    indiceCorrecto: 0,
    retroalimentacion: 'El nitrógeno se presenta como un elemento fundamental para impulsar el crecimiento vegetal.',
  ),
  // 46
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Cuál es la función del fósforo?',
    opciones: ['Mejorar el régimen hídrico', 'Ser esencial en la eficiencia de la fotosíntesis', 'Madurar los frutos', 'Controlar las plagas'],
    indiceCorrecto: 1,
    retroalimentacion: 'El fósforo participa en procesos importantes relacionados con la fotosíntesis.',
  ),
  // 47
  const PreguntaLombri(
    categoria: 'Reto Lombri', color: 'morado',
    texto: '¿Cuál es la función del potasio?',
    opciones: ['Estimula la germinación', 'Mejora el régimen hídrico de la planta y aumenta su tolerancia a la sequía', 'Madura los frutos', 'Forma el tallo'],
    indiceCorrecto: 1,
    retroalimentacion: 'El potasio ayuda a mejorar el manejo del agua en la planta y su tolerancia a condiciones de sequía.',
  ),
];

/// Se mantiene la misma firma que ya usa lombricarrera_juego_screen.dart:
/// obtenerPreguntasAleatorias(nivel, cantidad: N). Como cada nivel ahora
/// tiene menos de 30 preguntas (24 y 23), se repiten aleatoriamente hasta
/// completar la cantidad pedida, evitando repetir la misma dos veces seguidas.
List<PreguntaLombri> obtenerPreguntasAleatorias(int nivel, {int cantidad = 30}) {
  final banco = nivel == 1 ? bancoLombricarreraNivel1 : bancoLombricarreraNivel2;
  final resultado = <PreguntaLombri>[];
  int vueltas = 0;
  while (resultado.length < cantidad) {
    final tanda = List<PreguntaLombri>.from(banco)..shuffle();
    for (final p in tanda) {
      if (resultado.isNotEmpty && resultado.last.texto == p.texto && banco.length > 1) continue;
      resultado.add(p);
      if (resultado.length == cantidad) break;
    }
    vueltas++;
    if (vueltas > 50) break; // salvavidas por si el banco fuera muy pequeño
  }
  return resultado;
}