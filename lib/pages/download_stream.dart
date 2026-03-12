import 'package:flutter/material.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:stream/data/validatornotitifier_statenotifier.dart';
// import 'package:stream/konstants/constant.dart';
import 'package:stream/pages/streamTesting.dart';
import 'package:stream/providers/download_movie_provider.dart';

/// this page is gereneric it is set is such away it can consume both the series and movie
/// data and make use of them
///
// ignore: must_be_immutable
class DownloadStream extends ConsumerWidget {
  DownloadStream({super.key, this.movie_poster_url, this.series_poster_url});
  String? movie_poster_url;
  String? series_poster_url;

  @override
  //!add logic to select provider here
  Widget build(BuildContext context, WidgetRef ref) {
    var provider = ref.watch(downloadStream_movies_provider);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Container(
          //! the provider data body
          child: provider.when(
            data: (data) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 250.0,
                    width: double.infinity,
                    color: Colors.amber,
                    child: Hero(
                      tag: 'h1',
                      child: Image.network(
                        //todo... in this code below it make use of which poster is available
                        //todo... then answere depend on if it movie or series request for this page
                        this.series_poster_url == null
                            ? this.movie_poster_url!
                            : this.series_poster_url!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("${data.content.description}"),
                  ),
                  Stack(
                    children: [
                      Lottie.asset('assets/lotties/background.json'),
                      Container(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            spacing: 5.0,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                //! this is note my code am to study this code
                                onPressed: () async {
                                  final url = data.url_to_download;
                                  final filename = data.file.split('/').last;
                                  final progressNotifier = ref.read(
                                    downloadProgressProvider.notifier,
                                  );

                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      return Consumer(
                                        builder: (context, ref, _) {
                                          final progress = ref.watch(
                                            downloadProgressProvider,
                                          );
                                          return AlertDialog(
                                            title: Text('Downloading...'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                LinearProgressIndicator(
                                                  value: progress,
                                                ),
                                                SizedBox(height: 16),
                                                Text(
                                                  '${(progress * 100).toStringAsFixed(0)}%',
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );

                                  if (await Permission.storage
                                      .request()
                                      .isGranted) {
                                    Directory customDir = Directory(
                                      '/storage/emulated/0/Download/StreamApp',
                                    );
                                    if (!await customDir.exists()) {
                                      await customDir.create(recursive: true);
                                    }
                                    final savePath =
                                        '${customDir.path}/$filename';
                                    try {
                                      await Dio().download(
                                        url,
                                        savePath,
                                        onReceiveProgress: (received, total) {
                                          if (total != -1) {
                                            progressNotifier.state =
                                                received / total;
                                          }
                                        },
                                      );
                                      Navigator.of(
                                        context,
                                        rootNavigator: true,
                                      ).pop(); // Dismiss dialog
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Download completed: $savePath',
                                          ),
                                        ),
                                      );
                                      progressNotifier.state = 0.0;
                                    } catch (e) {
                                      Navigator.of(
                                        context,
                                        rootNavigator: true,
                                      ).pop(); // Dismiss dialog
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text('Download failed: $e'),
                                        ),
                                      );
                                      progressNotifier.state = 0.0;
                                    }
                                  } else {
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pop(); // Dismiss dialog
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Storage permission denied',
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: Text('Download'),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(
                                    MediaQuery.of(context).size.width / 2 -
                                        15.0,
                                    40.0,
                                  ),
                                ),
                              ),
                              //! stream button here.......
                              ElevatedButton(
                                onPressed: () {
                                  print(
                                    'the next url is :${data.url_to_video}',
                                  );
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VideoPlayerPage(
                                        videoUrl: data.url_to_video,
                                      ),
                                    ),
                                  );
                                },
                                child: Text('Stream'),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(
                                    MediaQuery.of(context).size.width / 2 -
                                        15.0,
                                    40.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
            error: (error, stackTrace) {
              return Center(child: Text('$error'));
            },
            loading: () => Center(child: CircularProgressIndicator()),
          ),

          // !image sitteing
        ),
      ),
    );
  }
}
