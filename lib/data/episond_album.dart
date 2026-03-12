// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class EpisondAlbum {
  final int season;
  final String title;
  final int episode_number;
  final String description;
  final String release_date;
  final String to_video;
  final String poster_path;

  EpisondAlbum({
    required this.season,
    required this.title,
    required this.episode_number,
    required this.description,
    required this.release_date,
    required this.to_video,
    required this.poster_path,
  });

  factory EpisondAlbum.fromMap(Map<String, dynamic> map) {
    return EpisondAlbum(
      season: map['season'] as int,
      title: map['title'] as String,
      episode_number: map['episode_number'] as int,
      description: map['description'] as String,
      release_date: map['release_date'] as String,
      to_video: map['to_video'] as String,
      poster_path: map['poster_path'] as String,
    );
  }
}
