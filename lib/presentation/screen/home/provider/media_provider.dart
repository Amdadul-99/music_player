import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_player/data/model/songs_model.dart';
import 'package:music_player/domain/entities/songs.dart';

class MediaProvider extends ChangeNotifier{
  final AudioPlayer _audioPlayer = AudioPlayer();

  final List<Songs> _playlist = SongsModel.getSampleSongs();

  int _currentIndex = 0;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  List<Songs> get playlist => _playlist;
  Songs? get currentSong =>
      playlist.isNotEmpty ? playlist[_currentIndex] : null;
  bool get isPlaying => _isPlaying;
  Duration get duration => _duration;
  Duration get position => _position;
  int get currentIndex => _currentIndex;

  MediaProvider(){
    _initiAudioPlayer();
  }
  void _initiAudioPlayer() {
    // new song load and we know its length
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _duration = newDuration;
      notifyListeners();
    });

    //Position changes update
    _audioPlayer.onPositionChanged.listen((newPosition) {
      _position = newPosition;
      notifyListeners();
    });

    // play, pause, stopped, completed
    _audioPlayer.onPlayerStateChanged.listen((state) {
      _isPlaying = state == PlayerState.playing;
      notifyListeners();
    });

    //Automatically play next song
    _audioPlayer.onPlayerComplete.listen((event) {
    });

    //
    if(_playlist.isNotEmpty){}
  }
  //Method to load the current song into the audio player
  Future<void> _setAudioSource() async{
    if(currentSong != null){
      final url = currentSong!.url;
      await _audioPlayer.setSourceUrl(url);

      _duration = Duration(seconds: currentSong!.durationSeconds);
      _position = Duration.zero;

      notifyListeners();
    }
  }

  Future<void> _playCurrentSong() async {
    await _setAudioSource();
    await _audioPlayer.play(UrlSource(currentSong!.url));
    notifyListeners();
  }

  Future<void> playPause() async {
    if(_isPlaying){
      await _audioPlayer.pause();
    }else{
      await _audioPlayer.play(UrlSource(currentSong!.url));
    }

  }

  Future<void> playSongAtIndex(int index) async{
    if (index >= 0 && index < _playlist.length) {
      _currentIndex = index;
       await _playCurrentSong();
    }
  }

  Future<void> playNext() async{
    _currentIndex = (_currentIndex - 1) % _playlist.length;
    await _playCurrentSong();

  }
  Future<void> playPrevious() async{
    _currentIndex = (_currentIndex - 1 + _playlist.length) % _playlist.length;
    await _playCurrentSong();
  }
  Future<void> seek(Duration position) async{
    await _audioPlayer.seek(position);
  }

  @override
  void dispose(){
    //TODO: implement dispose
    super.dispose();
    _audioPlayer.dispose();
  }
}