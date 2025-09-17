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
    spotify.addSong(
      Song(
        id: "1",
        title: "Bohemian Rhapsody",
        artist: "Queen",
        genre: "Rock",
        duration: 354,
      ),
    );
    spotify.addSong(
      Song(
        id: "2",
        title: "Billie Jean",
        artist: "Michael Jackson",
        genre: "Pop",
        duration: 294,
      ),
    );
    spotify.addSong(
      Song(
        id: "3",
        title: "Smells Like Teen Spirit",
        artist: "Nirvana",
        genre: "Rock",
        duration: 301,
      ),
    );
    spotify.addSong(
      Song(
        id: "4",
        title: "Shape of You",
        artist: "Ed Sheeran",
        genre: "Pop",
        duration: 240,
      ),
    );
    spotify.addSong(
      Song(
        id: "5",
        title: "Thunderstruck",
        artist: "AC/DC",
        genre: "Rock",
        duration: 290,
      ),
    );
  }

  void _playSequential() {
    setState(() {
      currentIterator = spotify.createSequentialIterator();
      currentSong = null;
      selectedMode = 'sequential';
    });
  }

  void _playRandom() {
    setState(() {
      currentIterator = spotify.createRandomIterator();
      currentSong = null;
      selectedMode = 'random';
    });
  }

  void _playByGenre(String genre) {
    setState(() {
      currentIterator = spotify.createGenreIterator(genre);
      currentSong = null;
      selectedMode = genre;
    });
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
                  ElevatedButton(
                    onPressed: _playSequential,
                    style:
                        selectedMode == 'sequential'
                            ? ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade200,
                            )
                            : null,
                    child: const Text("Modo Secuencial"),
                  ),
                  ElevatedButton(
                    onPressed: _playRandom,
                    style:
                        selectedMode == 'random'
                            ? ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade200,
                            )
                            : null,
                    child: const Text("Modo Aleatorio"),
                  ),
                  ElevatedButton(
                    onPressed: () => _playByGenre("Rock"),
                    style:
                        selectedMode == 'Rock'
                            ? ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade200,
                            )
                            : null,
                    child: const Text("Modo por Género: Rock"),
                  ),
                  ElevatedButton(
                    onPressed: () => _playByGenre("Pop"),
                    style:
                        selectedMode == 'Pop'
                            ? ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade200,
                            )
                            : null,
                    child: const Text("Modo por Género: Pop"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _nextSong,
              child: const Icon(Icons.skip_next),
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
