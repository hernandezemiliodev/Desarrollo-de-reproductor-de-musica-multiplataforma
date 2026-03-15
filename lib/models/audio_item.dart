import 'dart:collection';

final List<AudioItem> initialAudioList = [
  AudioItem(null, "reminiscencias.mp3", "Reminiscencias", "Julio Jaramillo", "assets/reminiscencias.png"),
  AudioItem(null, "allthat.mp3", "All that", "Mayelo", "assets/allthat_colored.jpg"),
  AudioItem(null, "love.mp3", "Love", "Diego", "assets/love_colored.jpg"),
  AudioItem(null, "thejazzpiano.mp3", "Jazz Piano", "Jazira", "assets/thejazzpiano_colored.jpg"),
  AudioItem(null, "billete_grande.mp3", "Billete Grande (En Vivo)", "Fuerza Regida X Edgardo Nuñez", "assets/billete_grande.png"),
  AudioItem(null, "el_sinaloense_y_el_kora.mp3", "El Sinaloense y el Kora", "Banda El Recodo", "assets/el_sinaloense_y_el_kora.png"),
  AudioItem(null, "el24.mp3", "El 24", "Tigrillo Palma", "assets/el24.png"),
  AudioItem(null, "nothing_else.mp3", "Nothing Else Matters", "Metallica", "assets/nothing_else.png"),
  AudioItem(null, "lose_yourself.mp3", "Lose Yourself", "Eminem", "assets/lose_yourself.png"),
];

class AudioItem {
  final int? id;
  final String assetPath;
  final String title;
  final String artist;
  final String imagePath;

  AudioItem(this.id, this.assetPath, this.title, this.artist, this.imagePath);

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'assetPath': assetPath,
      'title': title,
      'artist': artist,
      'imagePath': imagePath,
    };
  }

  factory AudioItem.fromMap(Map<String, dynamic> map) {
    return AudioItem(
      map['id'] as int,
      map['assetPath'] as String,
      map['title'] as String,
      map['artist'] as String,
      map['imagePath'] as String,
    );
  }
}
