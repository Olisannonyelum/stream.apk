//todo

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/providers/movie_provider.dart';
import 'package:stream/providers/series_provider.dart';

class SeriesTabviewPage extends ConsumerStatefulWidget {
  const SeriesTabviewPage({super.key});

  @override
  ConsumerState<SeriesTabviewPage> createState() => SeriesTabviewPageState();
}

class SeriesTabviewPageState extends ConsumerState<SeriesTabviewPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('change made');
  }

  //!assingning value to url in notifier before triggering
  void getnes() {}

  @override
  Widget build(BuildContext context) {
    // final seriesAsync = ref.watch(seriesprovider);
    final notifier = ref.read(seriesprovider.notifier);
    // final notifier = ref.read(movieProvider.notifier);
    // final movie = ref.watch(movieProvider.notifier);

    return ref
        .watch(seriesprovider)
        .when(
          //! data section
          data: (series) => SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.fromLTRB(5.0, 10.0, 5.0, 0.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(spacing: 6.0, children: series),

                    SizedBox(height: 15.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: notifier.getPreviousPage,
                          icon: Icon(Icons.arrow_back_ios),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.refresh_outlined),
                        SizedBox(width: 10),
                        IconButton(
                          onPressed:
                              notifier.getNextPage, //notifier.getNextPage,
                          icon: Icon(Icons.arrow_forward_ios),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.0),
                  ],
                ),
              ),
            ),
          ),
          //! error section
          error: (error, stackTrace) => Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('$error'),
                  ElevatedButton(
                    onPressed: () {
                      print('the error is ${error}');
                      notifier.getData();
                    },
                    child: Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
          //! loading section
          loading: () => Scaffold(
            body: SafeArea(child: Center(child: CircularProgressIndicator())),
          ),
        );
  }
}
