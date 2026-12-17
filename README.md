# ExpediciÃ³n Ambiental

AplicaciÃ³n mÃ³vil educativa desarrollada en **Flutter** para fortalecer la educaciÃ³n ambiental en estudiantes de la **InstituciÃ³n Educativa Municipal Morasurco**, ubicada en el corregimiento de Morasurco, Pasto, NariÃ±o. ReÃºne tres juegos digitales basados en el material didÃ¡ctico del proyecto *ExpediciÃ³n Ambiental* y registra informaciÃ³n sobre el desempeÃ±o de las partidas para su posterior anÃ¡lisis.

Proyecto desarrollado como **trabajo de grado de IngenierÃ­a de Sistemas** en la **Universidad de NariÃ±o**, siguiendo la metodologÃ­a **Mobile-D**, bajo el semillero **Green Clouds** y los grupos de investigaciÃ³n **PÃFIL** y **Galeras.Net**.

---

## Juegos

### ClasificatÃ³n

Juego de separaciÃ³n de residuos en la fuente. El estudiante arrastra cada residuo al contenedor correspondiente.

- 4 contenedores: **blanco** (aprovechables), **verde** (orgÃ¡nicos), **rojo** (peligrosos) y **negro** (no aprovechables).
- Cada ronda presenta 6 residuos seleccionados al azar de un banco de 26.
- 3 vidas. Cuando el estudiante se equivoca, aparece una **pregunta salvavidas** con apoyo de una imagen. Si responde correctamente, conserva su vida.
- Dos niveles de dificultad.
- Recompensa: 50 hojas doradas por cada acierto directo y 15 por cada pregunta salvavidas acertada.

### LombriCarrera

Carrera por turnos sobre un tablero de 20 casillas, inspirada en el juego fÃ­sico de lombricultura.

- Modos de juego: **persona contra IA** o **dos jugadores** en el mismo dispositivo.
- En cada turno se lanza un dado (de 1 a 4) y se selecciona aleatoriamente una categorÃ­a: lombricultura, cuidado, reciclaje o reto.
- El jugador responde una pregunta de opciÃ³n mÃºltiple. Las opciones se mezclan en cada turno.
- Si responde correctamente, avanza el nÃºmero de casillas indicado por el dado.
- DespuÃ©s de cada respuesta se presenta una retroalimentaciÃ³n educativa.
- La IA utiliza una probabilidad fija de acierto del 60 %; no corresponde a un modelo de inteligencia artificial.
- Dos niveles de dificultad: primaria y secundaria.
- Recompensa: 10 hojas doradas por respuesta correcta y 50 por ganar la carrera.

### Tesoros Ambientales

ExploraciÃ³n de un mapa ilustrado de Morasurco con **9 veredas**: San Juan Bajo, San Juan Alto, La JoseÃ±a, TosoabÃ­, Daza, Chachatoy, Pinasaco, San Antonio de Aranda y Tescual.

- 24 tesoros distribuidos en dos niveles (12 por nivel).
- Cada tesoro estÃ¡ asociado a un servicio ecosistÃ©mico de su vereda.
- El estudiante lee una pista, abre la misiÃ³n y clasifica el recurso en una de las cuatro categorÃ­as: **provisiÃ³n, regulaciÃ³n, soporte o cultural**.
- Cuando acierta, aparece la moneda del servicio mediante una animaciÃ³n y recibe 15 hojas doradas.
- Cuando falla, recibe retroalimentaciÃ³n sobre la categorÃ­a correcta, sin obtener monedas.
- Las veredas se desbloquean progresivamente.
- Los tesoros conseguidos se conservan en la secciÃ³n **Mi colecciÃ³n**.

### Otras funciones

- **Hojas doradas:** moneda global que se obtiene jugando y permite desbloquear contenido.
- **Perfil:** permite visualizar el nombre y el avatar del jugador.
- **Logros e insignias:** asociados al progreso en los juegos.
- **Ver infografÃ­as:** secciÃ³n disponible desde la pantalla principal con cuatro infografÃ­as de LombriCarrera. Cada una se muestra durante 10 segundos y no permite retroceder. Los primeros cuatro accesos otorgan 100 hojas doradas cada uno, para un mÃ¡ximo de 400.
- **Ajustes:** incluye opciones de configuraciÃ³n y restablecimiento del progreso.
- **Audio:** mÃºsica de fondo y efectos de sonido.
- **Persistencia local:** el progreso del jugador se guarda en el dispositivo.

---

## TecnologÃ­as

| Ãrea | TecnologÃ­a |
|---|---|
| Framework | Flutter / Dart |
| Interfaz | Material 3 |
| GestiÃ³n de estado | `flutter_riverpod` |
| Persistencia local | `shared_preferences` |
| Animaciones | `flutter_animate`, `confetti` |
| Audio | `audioplayers` |
| Backend de datos | Firebase Core y Cloud Firestore |
| Identificador anÃ³nimo | `uuid` |
| InformaciÃ³n del dispositivo | `device_info_plus` |

**Plataforma objetivo:** Android.

---

## Estructura del proyecto

```text
lib/
â”œâ”€â”€ models/      # Modelos de partidas, preguntas y misiones
â”œâ”€â”€ providers/   # Estado global con Riverpod
â”œâ”€â”€ screens/     # Pantallas principales y minijuegos
â”‚   â””â”€â”€ tesoros/ # Pantallas de Tesoros Ambientales
â”œâ”€â”€ services/    # IdentificaciÃ³n y registro de datos en Firebase
â””â”€â”€ widgets/     # Componentes reutilizables de la interfaz

assets/
â”œâ”€â”€ images/      # Interfaz, residuos, tesoros, monedas e infografÃ­as
â”œâ”€â”€ avatars/     # Avatares de los jugadores
â””â”€â”€ audio/       # MÃºsica y efectos de sonido
```

---

## InstalaciÃ³n y ejecuciÃ³n

### Requisitos

- Flutter SDK.
- Dart SDK (incluido con Flutter).
- Android Studio o Android SDK.
- Git.
- Dispositivo fÃ­sico o emulador Android.

### Clonar el repositorio

```bash
git clone https://github.com/ivanp365/Juegoexpedicion.git
cd Juegoexpedicion
```

### Instalar dependencias

```bash
flutter pub get
```

### Ejecutar la aplicaciÃ³n

```bash
flutter run
```

### Revisar el cÃ³digo

```bash
flutter analyze
```

### Generar el APK

```bash
flutter build apk --release
```

El archivo APK generado se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## ConfiguraciÃ³n de Firebase

La aplicaciÃ³n utiliza **Firebase Cloud Firestore** para almacenar informaciÃ³n de los jugadores y los resultados de las partidas.

Para ejecutar el proyecto con una configuraciÃ³n propia de Firebase:

1. Crear un proyecto en Firebase.
2. Registrar la aplicaciÃ³n Android utilizando el identificador de paquete correspondiente.
3. Descargar el archivo `google-services.json`.
4. Ubicarlo en:

```text
android/app/google-services.json
```

5. Verificar la configuraciÃ³n de Firebase y ejecutar nuevamente la aplicaciÃ³n.

El archivo `google-services.json` no se incluye en este repositorio por contener informaciÃ³n de configuraciÃ³n del proyecto. Cada instalaciÃ³n debe utilizar la configuraciÃ³n correspondiente a su propio proyecto Firebase.

Para una eventual compilaciÃ³n en iOS tambiÃ©n se requiere completar la configuraciÃ³n especÃ­fica de Firebase para esa plataforma.

**Importante:** el registro remoto de partidas depende de la configuraciÃ³n de Firebase y de la disponibilidad de conexiÃ³n. La aplicaciÃ³n conserva localmente el progreso del jugador.

---

## Datos registrados en Firebase

Al finalizar una partida, la aplicaciÃ³n puede enviar un registro a Cloud Firestore. Para relacionar los registros se utiliza un identificador UUID generado por la aplicaciÃ³n y almacenado localmente en el dispositivo.

Las colecciones utilizadas son:

- **jugadores:** almacena informaciÃ³n de registro del jugador, incluyendo su identificador, nombre y fecha de registro.
- **partidas:** almacena los resultados y datos de uso de cada partida.

Los campos registrados en la colecciÃ³n `partidas` incluyen:

| Campo | DescripciÃ³n |
|---|---|
| `idJugador` | Identificador UUID asociado al jugador |
| `minijuego` | Juego realizado: ClasificatÃ³n, LombriCarrera o Tesoros Ambientales |
| `puntaje` | Resultado obtenido segÃºn la lÃ³gica de cada minijuego |
| `fecha` | Fecha y hora del registro |
| `tiempo_segundos` | DuraciÃ³n de la partida en segundos |
| `toques_invalidos` | Cantidad de acciones o respuestas incorrectas registradas |
| `aperturas_instrucciones` | Cantidad de veces que se consultaron las instrucciones, cuando aplica |
| `monedas_obtenidas` | Hojas doradas obtenidas durante la partida |

El identificador UUID no corresponde directamente a un nÃºmero de identificaciÃ³n personal ni a un identificador fÃ­sico del dispositivo. Se almacena localmente y puede cambiar si se eliminan los datos de la aplicaciÃ³n o se reinstala.

Los registros de las partidas no incluyen el nombre del jugador como campo propio. Sin embargo, la colecciÃ³n `jugadores` sÃ­ almacena un campo `nombre`.

Estos datos complementan la evaluaciÃ³n del proyecto mediante indicadores de:

- **Efectividad:** resultados y puntajes obtenidos.
- **Eficiencia:** tiempo empleado en las actividades.
- **AutonomÃ­a:** consulta de instrucciones y necesidad de ayuda.

El tratamiento y acceso a los datos debe realizarse con las autorizaciones correspondientes y reglas de seguridad adecuadas en Firebase.

---

## Panel de monitoreo

El proyecto cuenta ademÃ¡s con un **panel web desarrollado en Next.js**, conectado a la misma base de datos de Cloud Firestore.

Sus funcionalidades incluyen:

- VisualizaciÃ³n de puntajes, tiempos, errores y consultas de instrucciones.
- Consulta de resultados por minijuego.
- ExportaciÃ³n de registros en formato CSV para el anÃ¡lisis estadÃ­stico.
- GeneraciÃ³n de un cÃ³digo QR para facilitar la descarga del APK.

El anÃ¡lisis presentado por el panel se basa en reglas y cÃ¡lculos definidos para los indicadores del proyecto; no utiliza modelos de inteligencia artificial.

---

## Contexto de investigaciÃ³n

La aplicaciÃ³n forma parte de un proyecto de investigaciÃ³n orientado a evaluar el impacto de la digitalizaciÃ³n del material didÃ¡ctico de *ExpediciÃ³n Ambiental*.

El estudio contempla:

- **Enfoque:** cuantitativo.
- **DiseÃ±o:** cuasi-experimental de grupo Ãºnico, con aplicaciÃ³n de pretest y postest.
- **Instrumentos:** prueba de conocimientos de opciÃ³n mÃºltiple y encuesta de percepciÃ³n tipo Likert.
- **AnÃ¡lisis estadÃ­stico:** prueba de rangos con signo de Wilcoxon y cÃ¡lculo del tamaÃ±o del efecto.
- **Datos complementarios:** registros de uso y desempeÃ±o almacenados en Firestore.

Al tratarse de un diseÃ±o de grupo Ãºnico, los resultados permiten analizar cambios y asociaciones observadas, pero no establecer por sÃ­ solos relaciones causales definitivas.

El trabajo de campo se desarrollÃ³ en la InstituciÃ³n Educativa Municipal Morasurco, con autorizaciÃ³n institucional.

---

## CrÃ©ditos

- **Autor:** Carlos IvÃ¡n Pardo PotosÃ­, estudiante de IngenierÃ­a de Sistemas, Universidad de NariÃ±o.
- **Directora:** Mag. Sandra Marleni Vallejo Chamorro.
- **Codirectora:** Mag. Gloria Cristina Luna Cabrera.
- **Semillero:** Green Clouds.
- **Grupos de investigaciÃ³n:** PÃFIL y Galeras.Net.
- **InstituciÃ³n participante:** InstituciÃ³n Educativa Municipal Morasurco.

Agradecimientos a la instituciÃ³n educativa, sus directivos, docentes y estudiantes por su participaciÃ³n y apoyo durante el desarrollo del proyecto.

---

## Licencia

Proyecto acadÃ©mico desarrollado en el marco del trabajo de grado de IngenierÃ­a de Sistemas de la Universidad de NariÃ±o.

La licencia de distribuciÃ³n y uso del cÃ³digo fuente estÃ¡ pendiente de definiciÃ³n.
