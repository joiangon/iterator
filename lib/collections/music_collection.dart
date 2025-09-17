import 'package:mobile_architecture_design_flutter_iterator_pattern/iterators/song_iterator.dart';

abstract class MusicCollection {
  SongIterator createSequentialIterator();
  SongIterator createRandomIterator();
  SongIterator createGenreIterator(String genre);
}
