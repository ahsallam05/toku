import 'package:audioplayers/audioplayers.dart';

class DataModel {
  final String sound;
  final String? image;
  final String jpName;
  final String enName;
  const DataModel(
      {required this.sound,
      this.image,
      required this.jpName,
      required this.enName});
  playSound() {
    final player = AudioPlayer();
    player.play(AssetSource(sound));
  }
}
