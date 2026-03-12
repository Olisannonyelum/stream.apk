import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:stream/data/series_album.dart';
import 'package:stream/konstants/constant.dart';
import 'package:stream/widgets/choisecardseries.dart';
import 'package:stream/widgets/series_card.dart';

class SeriesProvider extends StateNotifier<AsyncValue<List<Widget>>> {
  SeriesProvider() : super(AsyncValue.loading()) {
    getData();
  }

  Uri url = Uri.parse('http://${ServerINFO.IP}/vidoe/api/series/');
  Uri? next;
  Uri? previous;

  Future<void> getData({
    bool wantNextPage = false,
    bool wantPreviousPage = false,
  }) async {
    try {
      if (wantNextPage) {
        //todo : if next url is null use url
        print('request for next page');
        this.url = this.next == null ? this.url : next!;
      } else if (wantPreviousPage) {
        //todo : if previous url is null make use of url
        this.url = this.previous == null ? this.url : previous!;
        print('$url...............');
      }

      state = AsyncValue.loading();
      List<Widget> Series = [];
      var respond = await http.get(this.url);
      Map<String, dynamic> respond1 = jsonDecode(respond.body);
      this.next = respond1['next'] == null ? null : Uri.parse(respond1['next']);
      this.previous = respond1['previous'] == null
          ? null
          : Uri.parse(respond1['previous']);
      var results = respond1['results'];
      for (var i in results) {
        Series.add(SeriesCard(seriesAlbum: SeriesAlbum.fromMap(i)));
      }
      state = AsyncValue.data(Series);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void getNextPage() => getData(wantNextPage: true);

  void getPreviousPage() => getData(wantPreviousPage: true);
}

class ChoiceSelectNotifierSeries
    extends StateNotifier<AsyncValue<List<Widget>>> {
  ChoiceSelectNotifierSeries() : super(const AsyncValue.loading()) {
    // this.getData();
  }

  //todo
  void updateurl({required String url}) {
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
        ChoiceCardSeries(
          listSpecificseriesAlbum: ListSpecificSeriesAlbum.fromMap(i),
        ),
      );
    }
    print('the data contain${data}');

    state = AsyncData(data);
  }
}

final ChoiceSelectSeriesProvider = StateNotifierProvider(
  (ref) => ChoiceSelectNotifierSeries(),
);

final seriesprovider = StateNotifierProvider((ref) => SeriesProvider());

/*"seasons": "http://127.0.0.1:8000/vidoe/api/list_specific_seasons/1/",
            "poster": "http://127.0.0.1:8000/posters/download.jpeg",
            "poster_path": "http://127.0.0.1:8000/vidoe/api/poster/1/"
            
            
            
            
            
            */
