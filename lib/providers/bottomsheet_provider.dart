import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:stream/data/episond_album.dart';
import 'package:stream/data/series_album.dart';
import 'package:stream/widgets/choisecardseries.dart';
import 'package:stream/widgets/episode_listtile.dart';
import 'package:stream/widgets/series_card.dart';

class BottomsheetProvider extends StateNotifier<AsyncValue<List<Widget>>> {
  BottomsheetProvider() : super(const AsyncValue.loading()) {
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
    try {
      state = AsyncValue.loading();
      // try {
      var respond = await http.get(Uri.parse(this.url!));
      List respond1 = jsonDecode(respond.body);
      List<Widget> data = [];
      print('.........$respond1..............');
      for (var i in respond1) {
        print(i);
        data.add(
          EpisodeListtile(episode_album: EpisondAlbum.fromMap(i)),
          // ChoiceCardSeries(
          //   listSpecificseriesAlbum: ListSpecificSeriesAlbum.fromMap(i),
          // ),
        );
      }
      print('the data contain${data}');

      state = AsyncValue.data(data);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

final bottomsheetprovider = StateNotifierProvider(
  (ref) => BottomsheetProvider(),
);
