import 'package:flutter/material.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/collections/spotify.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/entities/song.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/song_iterator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const String _sequentialMode = 'sequential';
  static const String _randomMode = 'random';
  static const String _rockGenre = 'Rock';
  static const String _popGenre = 'Pop';
  
  final Spotify spotify = Spotify();
  SongIterator? currentIterator;
  Song? currentSong;
  String? selectedMode;

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }

  void _loadSongs() {
    final songs = [
      ("1", "Bohemian Rhapsody", "Queen", _rockGenre, 354),
      ("2", "Billie Jean", "Michael Jackson", _popGenre, 294),
      ("3", "Smells Like Teen Spirit", "Nirvana", _rockGenre, 301),
      ("4", "Shape of You", "Ed Sheeran", _popGenre, 240),
      ("5", "Thunderstruck", "AC/DC", _rockGenre, 290),
    ];
    
    for (final (id, title, artist, genre, duration) in songs) {
      spotify.addSong(Song(id: id, title: title, artist: artist, genre: genre, duration: duration));
    }
  }

  void _setMode(String mode) {
    setState(() {
      selectedMode = mode;
      currentSong = null;
      currentIterator = _createIterator(mode);
    });
  }
  
  SongIterator _createIterator(String mode) {
    switch (mode) {
      case _sequentialMode:
        return spotify.createSequentialIterator();
      case _randomMode:
        return spotify.createRandomIterator();
      default:
        return spotify.createGenreIterator(mode);
    }
  }

  void _nextSong() {
    if (currentIterator != null && currentIterator!.hasMore()) {
      setState(() {
        currentSong = currentIterator!.getNext();
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Fin de la playlist")));
    }
  }

  void _restartPlaylist() {
    if (selectedMode != null) {
      setState(() {
        currentIterator = _createIterator(selectedMode!);
        currentSong = null;
      });
    }
  }

  Widget _buildModeButton(String mode, String text) {
    return ElevatedButton(
      onPressed: () => _setMode(mode),
      style: selectedMode == mode
          ? ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade200)
          : null,
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Spotify Iterator"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  _buildModeButton(_sequentialMode, "Modo Secuencial"),
                  _buildModeButton(_randomMode, "Modo Aleatorio"),
                  _buildModeButton(_rockGenre, "Modo por Género: Rock"),
                  _buildModeButton(_popGenre, "Modo por Género: Pop"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _restartPlaylist,
                  child: const Icon(Icons.restart_alt),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _nextSong,
                  child: const Icon(Icons.skip_next),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (currentSong != null)
              Card(
                elevation: 5,
                child: ListTile(
                  title: Text(currentSong!.title),
                  subtitle: Text(
                    "${currentSong!.artist} • ${currentSong!.genre}",
                  ),
                  trailing: Text("${currentSong!.duration}s"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
