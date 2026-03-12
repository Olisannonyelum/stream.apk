import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/data/sendingfrom.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/pages/download_stream.dart';
import 'package:stream/providers/download_movie_provider.dart';
import 'package:stream/providers/movie_provider.dart';

//! delete this below
class ChoiceCard extends ConsumerStatefulWidget {
  const ChoiceCard({super.key, required this.listSpecificMovieAlbum});
  // final MovieAlbum movieAlbum;
  final ListSpecificMovieAlbum listSpecificMovieAlbum;

  @override
  ConsumerState<ChoiceCard> createState() => _ChoiceCardState();
}

class _ChoiceCardState extends ConsumerState<ChoiceCard> {
  void updateDownloadProvider() {
    this.ref
        .read(downloadStream_movies_provider.notifier)
        .updateUrl(url: widget.listSpecificMovieAlbum.to_video);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print('movieCard.....................');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DownloadStream(
              movie_poster_url: widget.listSpecificMovieAlbum.poster_path,
            ),
          ),
        );
        //! updating the downloadProvider url
        this.updateDownloadProvider();
      },
      child: Container(
        height: 113 * 2,
        width: 112,
        child: Column(
          spacing: 5,
          children: [
            Expanded(
              flex: 6,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10.0),
                child: Image.network(
                  this.widget.listSpecificMovieAlbum.poster_path,
                  fit: BoxFit.cover,
                  // height: double.infinity,
                  // width: double.infinity,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                '${widget.listSpecificMovieAlbum.title}Part${widget.listSpecificMovieAlbum.part_number}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
