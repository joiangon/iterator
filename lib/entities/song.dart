class Song {
  final String id;
  final String title;
  final String artist;
  final String genre;
  final int duration;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.genre,
    required this.duration,
  });

  String getId() => id;
  String getTitle() => title;
  String getArtist() => artist;
  String getGenre() => genre;
  int getDuration() => duration;
}
