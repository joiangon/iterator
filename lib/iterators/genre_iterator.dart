import 'package:mobile_architecture_design_flutter_iterator_pattern/collections/spotify.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/entities/song.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/song_iterator.dart';

class GenreIterator implements SongIterator {
  final Spotify spotify;
  final List<Song> cache;
  int currentPosition = 0;

  GenreIterator(this.spotify, String genre)
    : cache =
          spotify.getSongs().where((song) => song.getGenre() == genre).toList();

  @override
  Song? getNext() {
    if (hasMore()) {
      return cache[currentPosition++];
    }
    return null;
  }

  @override
  bool hasMore() {
    return currentPosition < cache.length;
  }
}
