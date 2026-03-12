import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/widgets/movies_card.dart';
import 'package:http/http.dart' as http;

mixin AddMovieMixing {
  final moviePage = Uri.parse('http://192.168.1.136:8000/vidoe/api/movies/');
  Uri? previous;
  Uri? next;

  List<Widget> movies = [];

  Future<void> addMovie({
    required var result,
    required VoidCallback onCardTap,
  }) async {
    movies.clear();
    print('...........jjj........');
    for (var i in result) {
      // print(i);
      var data1 = MovieAlbum.formjson(i);
      movies.add(MoviesCard(movieAlbum: data1));
    }
  }

  // Future<void> pageRequest() async{

  // }

  Future<void> getData({bool? wantNextPage, bool? wantPrevious}) async {
    // bool? wantNextPage;
    // bool? wantPrevious;
    try {
      if (wantNextPage == null && wantPrevious == null) {
        print('.............');
        var responds = await http.get(this.moviePage);

        // print(jsonDecode(responds.body));
        var result1 = jsonDecode(responds.body);
        print('${result1['previous']}..........d.................>');

        this.previous = (result1['previous'] == null)
            ? null
            : Uri.parse(result1['previous']);

        this.next = Uri.parse(result1['next']);

        List result = result1['results'];
        // print(result1[0]);
        await this.addMovie(result: result, onCardTap: this.getData);
      }
    } catch (e) {
      print('the error is $e');
    }
  }

  Future<void> getNexPage() async {
    try {
      var responds = await http.get(
        this.next == null ? this.moviePage : this.next!,
      );
      var result1 = jsonDecode(responds.body);
      this.previous = Uri.parse(result1['previous']);
      this.next = Uri.parse(result1['next']);

      List result = result1['results'];
      // print(result1[0]);
      await this.addMovie(result: result, onCardTap: this.getData);
    } catch (e) {
      print('the error is $e');
    }
  }
}
