import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/data/sendingfrom.dart';
import 'package:stream/data/series_album.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/providers/movie_provider.dart';
import 'package:stream/providers/series_provider.dart';

class SeriesCard extends ConsumerStatefulWidget {
  const SeriesCard({super.key, required this.seriesAlbum});
  final SeriesAlbum seriesAlbum;

  @override
  ConsumerState<SeriesCard> createState() => SeriesCardState();
}

class SeriesCardState extends ConsumerState<SeriesCard> {
  // final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // this.onTap();
        print('object');
        // print('the screen is ${MediaQuery.of(context).size.width}');
        // print('.....${this.widget.seriesAlbum.seasons}');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChoiceSelect(
              sendFrom: sendingFrom.fromSeries,
              Poster_url: widget.seriesAlbum.poster_path,
            ),
          ),
        );
        //todo updating the url in the choiceselectprovider notifier
        this.ref
            .read(ChoiceSelectSeriesProvider.notifier)
            .updateurl(url: widget.seriesAlbum.seasons);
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
                child: Hero(
                  tag: 'h1',
                  child: Image.network(
                    widget.seriesAlbum.poster_path,
                    fit: BoxFit.cover,
                    // height: double.infinity,
                    // width: double.infinity,
                  ),
                ),
              ),
            ),
            Expanded(flex: 2, child: Text('${widget.seriesAlbum.title}')),
          ],
        ),
      ),
    );
  }
}
