class AvatarModel {
  final String id;
  final String name;
  final String genero;
  final String imagePath;
  final int cost;

  const AvatarModel({
    required this.id,
    required this.name,
    required this.genero,
    required this.imagePath,
    this.cost = 0,
  });
}

/// CORREGIDO: antes este catálogo tenía nombres y precios distintos a
/// models/avatar.dart (kBoyAvatars/kGirlAvatars) para los MISMOS ids —
/// un niño elegía "Explorador" en la pantalla de inicio y luego, al abrir
/// su avatar desde el menú inferior (EscogeAvatarScreen), veía el mismo
/// personaje llamado "Marco" con un precio distinto. Ahora los nombres y
/// precios están sincronizados 1:1 con avatar.dart. Si en el futuro
/// agregan o cambian un avatar, hay que actualizar los dos archivos.
const List<AvatarModel> catalogoAvatares = [
  // ============ NIÑOS (mismos datos que kBoyAvatars en avatar.dart) ============
  AvatarModel(
      id: 'boy_1',
      name: 'Básico',
      genero: 'niño',
      imagePath: 'assets/avatars/boy_1.webp',
      cost: 0),
  AvatarModel(
      id: 'boy_2',
      name: 'Tecnológico',
      genero: 'niño',
      imagePath: 'assets/avatars/boy_2.webp',
      cost: 250),
  AvatarModel(
      id: 'boy_3',
      name: 'Explorador',
      genero: 'niño',
      imagePath: 'assets/avatars/boy_3.webp',
      cost: 550),
  AvatarModel(
      id: 'boy_4',
      name: 'Gamer',
      genero: 'niño',
      imagePath: 'assets/avatars/boy_4.webp',
      cost: 900),
  AvatarModel(
      id: 'boy_5',
      name: 'Guardabosques',
      genero: 'niño',
      imagePath: 'assets/avatars/boy_5.webp',
      cost: 1400),

  // ============ NIÑAS (mismos datos que kGirlAvatars en avatar.dart) ============
  AvatarModel(
      id: 'girl_1',
      name: 'Básica',
      genero: 'niña',
      imagePath: 'assets/avatars/girl_1.webp',
      cost: 0),
  AvatarModel(
      id: 'girl_2',
      name: 'Aventurera',
      genero: 'niña',
      imagePath: 'assets/avatars/girl_2.webp',
      cost: 250),
  AvatarModel(
      id: 'girl_3',
      name: 'Artista',
      genero: 'niña',
      imagePath: 'assets/avatars/girl_3.webp',
      cost: 550),
  AvatarModel(
      id: 'girl_4',
      name: 'Científica',
      genero: 'niña',
      imagePath: 'assets/avatars/girl_4.webp',
      cost: 900),
  AvatarModel(
      id: 'girl_5',
      name: 'Estudiosa',
      genero: 'niña',
      imagePath: 'assets/avatars/girl_5.webp',
      cost: 1400),
];
