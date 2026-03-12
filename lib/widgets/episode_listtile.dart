import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/episond_album.dart';
import 'package:stream/data/sendingfrom.dart';
// import 'package:stream/konstants/constant.dart';
import 'package:stream/pages/download_stream.dart';
import 'package:stream/providers/download_movie_provider.dart';

// enum sendingFrom { fromMovie, fromSeries }

class EpisodeListtile extends ConsumerStatefulWidget {
  const EpisodeListtile({super.key, required this.episode_album});
  // final sendingFrom sending_from = sendingFrom.fromSeries;
  final EpisondAlbum episode_album;

  @override
  ConsumerState<EpisodeListtile> createState() => _EpisodeListtileState();
}

class _EpisodeListtileState extends ConsumerState<EpisodeListtile> {
  void updateUrl() {
    /**the ideal is to set the url in which the state provider is to fetch datat from 
     * then after that setting the url the the getData function of the stateprovider is run
     * which will run getdata and so on
     */
    ref
        .read(downloadStream_movies_provider.notifier)
        .updateUrl(url: widget.episode_album.to_video);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        updateUrl();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DownloadStream(
              series_poster_url: widget.episode_album.poster_path,
            ),
          ),
        );
      },
      child: ListTile(
        leading: Image.network(widget.episode_album.poster_path),
        title: Text(widget.episode_album.title),
        subtitle: Text('Episode:${widget.episode_album.episode_number}'),
      ),
    );
  }
}
