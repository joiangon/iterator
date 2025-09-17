import 'package:mobile_architecture_design_flutter_iterator_pattern/collections/music_collection.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/entities/song.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/genre_iterator.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/random_iterator.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/sequential_iterator.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/song_iterator.dart';

class Spotify implements MusicCollection {
  final List<Song> songs = [];

  void addSong(Song song) {
    songs.add(song);
  }

  List<Song> getSongs() => songs;

  @override
  SongIterator createSequentialIterator() {
    return SequentialIterator(this);
  }

  @override
  SongIterator createRandomIterator() {
    return RandomIterator(this);
  }

  @override
  SongIterator createGenreIterator(String genre) {
    return GenreIterator(this, genre);
  }
}
