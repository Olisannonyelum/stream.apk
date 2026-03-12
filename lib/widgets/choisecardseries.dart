import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/data/series_album.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/pages/download_stream.dart';
import 'package:stream/providers/bottomsheet_provider.dart';
import 'package:stream/providers/download_movie_provider.dart';
import 'package:stream/providers/movie_provider.dart';
import 'package:stream/widgets/bottomsheet.dart';

class ChoiceCardSeries extends ConsumerStatefulWidget {
  const ChoiceCardSeries({super.key, required this.listSpecificseriesAlbum});
  // final MovieAlbum movieAlbum;
  final ListSpecificSeriesAlbum listSpecificseriesAlbum;

  @override
  ConsumerState<ChoiceCardSeries> createState() => _ChoiceCardSeriesState();
}

class _ChoiceCardSeriesState extends ConsumerState<ChoiceCardSeries> {
  //! i will change the logic in this function
  void updateButtonSheetUrl() {
    ref
        .read(bottomsheetprovider.notifier)
        .updateurl(url: widget.listSpecificseriesAlbum.episode);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        this.updateButtonSheetUrl();
        print(
          'a bottomsheet should appeare here${widget.listSpecificseriesAlbum.episode}',
        );
        showDraggableBottomSheet(context);
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(R
        //     builder: (context) => DownloadStream(
        //       movie_poster_url: widget.listSpecificseriesAlbum.poster_path,
        //     ),
        //   ),
        // );
        //! this logic will be update aswell
        // this.updateDownloadProvider();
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
                  this.widget.listSpecificseriesAlbum.poster_path,
                  fit: BoxFit.cover,
                  // height: double.infinity,
                  // width: double.infinity,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                '${widget.listSpecificseriesAlbum.title}Part${widget.listSpecificseriesAlbum.season_number}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
