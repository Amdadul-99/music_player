import 'package:music_player/domain/entities/songs.dart';

class SongModel extends Songs {
  const SongModel({
    required super.title,
    required super.artist,
    required super.url,
    required super.durationSeconds,
  });// : super(durationSeconds: 0);

  static List<Songs> getSampleSongs() {
    return const [
      SongModel(
        title: 'Lofi Study',
        artist: 'FASSounds',
        url:
        'https://cdn.pixabay.com/download/audio/2022/05/27/audio_1808fbf07a.mp3',
        durationSeconds: 146,
      ),
      SongModel(
        title: 'Good Night',
        artist: 'FASSounds',
        url:
        'https://cdn.pixabay.com/download/audio/2022/10/14/audio_9939f792cb.mp3',
        durationSeconds: 147,
      ),
      SongModel(
        title: 'Cinematic Time Lapse',
        artist: 'Lexin_Music',
        url:
        'https://cdn.pixabay.com/download/audio/2022/08/02/audio_884fe92c21.mp3',
        durationSeconds: 135,
      ),
      // নতুন কাজ করা mp3 লিঙ্ক
      SongModel(
        title: 'Calm Background',
        artist: 'Pixabay Audio',
        url:
        'https://cdn.pixabay.com/download/audio/2021/10/21/audio_15a3af751b.mp3',
        durationSeconds: 120,
      ),
      SongModel(
        title: 'Happy Upbeat Tune',
        artist: 'Pixabay Audio',
        url:
        'https://cdn.pixabay.com/download/audio/2021/08/04/audio_454eb5d1f5.mp3',
        durationSeconds: 180,
      ),
      SongModel(
        title: 'Relaxing Melody',
        artist: 'Pixabay Audio',
        url:
        'https://cdn.pixabay.com/download/audio/2021/11/10/audio_53bfc6b5cd.mp3',
        durationSeconds: 90,
      ),
    ];
  }
}
