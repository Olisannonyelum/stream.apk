import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:stream/data/download_stream_page_album.dart';

class DownloadPageProvider
    extends StateNotifier<AsyncValue<DownloadPageAlbum>> {
  DownloadPageProvider() : super(AsyncValue.loading());
  String? url;

  void updateUrl({required String url}) {
    print('updating.......');
    this.url = url;
    print('re triger state......');
    this.getData();
  }

  Future<void> getData() async {
    try {
      state = AsyncValue.loading();
      var respond = await http.get(Uri.parse(this.url!));
      Map<String, dynamic> respond1 = jsonDecode(respond.body);
      DownloadPageAlbum collectData = DownloadPageAlbum.fromjson(respond1);
      state = AsyncValue.data(collectData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

final downloadStream_movies_provider = StateNotifierProvider(
  (ref) => DownloadPageProvider(),
);

//! now create a downloadSerisProvider
