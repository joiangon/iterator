import 'dart:math';

import 'package:mobile_architecture_design_flutter_iterator_pattern/collections/spotify.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/entities/song.dart';
import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/song_iterator.dart';

class RandomIterator implements SongIterator {
  final Spotify spotify;
  final List<Song> cache;
  int currentPosition = 0;

  RandomIterator(this.spotify) : cache = List.from(spotify.getSongs()) {
    cache.shuffle(Random());
  }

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
