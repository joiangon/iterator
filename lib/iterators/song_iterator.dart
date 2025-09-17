import 'package:mobile_architecture_design_flutter_iterator_pattern/entities/song.dart';

abstract class SongIterator {
  Song? getNext();
  bool hasMore();
}
