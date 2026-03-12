import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/konstants/constant.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/widgets/choise_card_movie.dart';
import 'package:stream/widgets/movies_card.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// StateNotifier to manage movies and loading state
class MovieNotifier extends StateNotifier<AsyncValue<List<Widget>>> {
  MovieNotifier() : super(const AsyncValue.loading()) {
    getData();
  }

  Uri? next;
  Uri? previous;
  final Uri main = Uri.parse('http://${ServerINFO.IP}/vidoe/api/movies/');
  String? url = 'http://${ServerINFO.IP}/vidoe/api/movies/';
  // bool nest = true;

  //!testing this function
  void Retrigger() {
    // this.url = 'http://192.168.1.136:8000/vidoe/api/movies/';
    print('triggering....');
    this.getData();
  }

  Future<void> getData({
    bool wantNextPage = false,
    bool wantPreviousPage = false,
  }) async {
    state = const AsyncValue.loading();
    try {
      // // final url = wantNextPage && next != null
      // //    ? next.toString()
      // //    : 'http://192.168.1.136:8000/vidoe/api/movies/';

      if (wantNextPage) {
        //todo : if next url is null use url
        this.url = this.next == null ? this.url : next.toString();
      } else if (wantPreviousPage) {
        //todo : if previous url is null make use of url
        this.url = this.previous == null ? this.url : previous.toString();
        print('$url...............');
      }

      final response = await http.get(Uri.parse(url!));
      final result1 = jsonDecode(response.body);

      previous = result1['previous'] == null
          ? null
          : Uri.parse(result1['previous']);
      next = result1['next'] == null ? null : Uri.parse(result1['next']);
      List result = result1['results'];

      final movies = result
          .map<Widget>((i) => MoviesCard(movieAlbum: MovieAlbum.formjson(i)))
          .toList();
      state = AsyncValue.data(movies);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void getNextPage() => getData(wantNextPage: true);

  void getPreviousPage() => getData(wantPreviousPage: true);
}

final movieProvider =
    StateNotifierProvider<MovieNotifier, AsyncValue<List<Widget>>>(
      (ref) => MovieNotifier(),
    );

final ChoiceSelectMovieProvider =
    StateNotifierProvider<ChoiceSelectNotifierMovie, AsyncValue<List<Widget>>>(
      (ref) => ChoiceSelectNotifierMovie(),
    );

//!choiceSelect
class ChoiceSelectNotifierMovie
    extends StateNotifier<AsyncValue<List<Widget>>> {
  ChoiceSelectNotifierMovie() : super(const AsyncValue.loading()) {
    // this.getData();
  }

  //todo
  void updateUrl({required String url}) {
    this.url = url;
    print('url updated.......');
    //todo after updating the url i retrigger the getdata so as to change the state all over again
    getData();
  }

  String? url;
  Future<void> getData() async {
    state = AsyncValue.loading();
    // try {
    var respond = await http.get(Uri.parse(this.url!));
    List respond1 = jsonDecode(respond.body);
    List<Widget> data = [];
    print('.........$respond1..............');
    for (var i in respond1) {
      print(i);
      data.add(
        ChoiceCard(listSpecificMovieAlbum: ListSpecificMovieAlbum.fromMap(i)),
      );
    }
    print('the data contain${data}');

    // List<Widget> moviePart = respond1
    //     .map<Widget>(
    //       (i) => ChoiceCard(
    //         listSpecificMovieAlbum: ListSpecificMovieAlbum.fromMap(i),
    //       ),
    //     )
    //     .toList();
    state = AsyncData(data);
    // } catch (e) {
    //   print('the error is ${e}');
    //   state = AsyncValue.error(e, StackTrace.current);
    // }
  }
}
