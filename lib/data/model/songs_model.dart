import 'package:music_player/domain/entities/songs.dart';

class SongsModel extends Songs {
  const SongsModel({
    required super.title,
    required super.artist,
    required super.url,
    required super.durationSeconds,
  });

  static List<Songs> getSampleSongs() {
    return [
      SongsModel(
        title: "Shape of You",
        artist: "Ed Sheeran",
        url: "assets/music/shape_of_you.mp3",
        durationSeconds: 240,
      ),

      SongsModel(
        title: "Blinding Lights",
        artist: "The Weeknd",
        url: "assets/music/blinding_lights.mp3",
        durationSeconds: 200,
      ),

      SongsModel(
        title: "Perfect",
        artist: "Ed Sheeran",
        url: "assets/music/perfect.mp3",
        durationSeconds: 263,
      ),
    ];
  }
}
