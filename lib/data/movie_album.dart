// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MovieAlbum {
  // final Content content;
  final bool has_parts;
  final String to_movies;
  final String title;
  final String poster_path;
  final String duration;

  const MovieAlbum({
    required this.has_parts,
    required this.poster_path,
    required this.title,
    required this.to_movies,
    // required this.content,
    required this.duration,
  });

  factory MovieAlbum.formjson(Map<String, dynamic> json) {
    return switch (json) {
      {
        // "content": Map<String, dynamic> content,
        "has_parts": bool has_parts,
        "to_movies": String to_movies,
        "poster_path": String poster_path,
        "title": String title,
        "duration": String duration,
      } =>
        MovieAlbum(
          title: title,
          has_parts: has_parts,
          poster_path: poster_path,
          to_movies: to_movies,
          duration: duration,
          // content: Content.fromjson(content),
        ),
      _ => throw const FormatException('Failed to load video.'),
    };
  }
}

class ListSpecificMovieAlbum {
  final String poster_path;
  final String to_video;
  final String title;
  final int part_number;
  final int movie;

  ListSpecificMovieAlbum({
    required this.poster_path,
    required this.to_video,
    required this.title,
    required this.part_number,
    required this.movie,
  });

  factory ListSpecificMovieAlbum.fromMap(Map<String, dynamic> map) {
    return ListSpecificMovieAlbum(
      poster_path: map['poster_path'] as String,
      to_video: map['to_video'] as String,
      title: map['title'] as String,
      part_number: map['part_number'] as int,
      movie: map['movie'] as int,
    );
  }
}
