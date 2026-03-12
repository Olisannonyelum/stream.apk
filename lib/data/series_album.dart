// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SeriesAlbum {
  final String seasons;
  final String poster;
  final String poster_path;
  final String title;

  SeriesAlbum({
    required this.seasons,
    required this.poster,
    required this.poster_path,
    required this.title,
  });

  factory SeriesAlbum.fromMap(Map<String, dynamic> map) {
    return SeriesAlbum(
      title: map['title'] as String,
      seasons: map['seasons'] as String,
      poster: map['poster'] as String,
      poster_path: map['poster_path'] as String,
    );
  }
}

class ListSpecificSeriesAlbum {
  final String title;
  final int season_number;
  final String episode;
  final String poster;
  final String poster_path;

  ListSpecificSeriesAlbum({
    required this.title,
    required this.season_number,
    required this.episode,
    required this.poster,
    required this.poster_path,
  });

  factory ListSpecificSeriesAlbum.fromMap(Map<String, dynamic> map) {
    return ListSpecificSeriesAlbum(
      title: map['title'] as String,
      season_number: map['season_number'] as int,
      episode: map['episode'] as String,
      poster: map['poster'] as String,
      poster_path: map['poster_path'] as String,
    );
  }
}

/*

"title": "The.legend.of.Vox.Machina",
        "season_number": 1,
        "episode": "http://127.0.0.1:8000/vidoe/api/list_specific_episodes/1/",
        "poster": "http://127.0.0.1:8000/posters/download.jpeg",
        "poster_path": "http://127.0.0.1:8000/vidoe/api/poster/1/"
            
            
            */
