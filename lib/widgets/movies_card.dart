import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/movie_album.dart';
import 'package:stream/data/sendingfrom.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/pages/download_stream.dart';
import 'package:stream/providers/download_movie_provider.dart';
import 'package:stream/providers/movie_provider.dart';

class MoviesCard extends ConsumerStatefulWidget {
  const MoviesCard({super.key, required this.movieAlbum});
  final MovieAlbum movieAlbum;

  @override
  ConsumerState<MoviesCard> createState() => _MoviesCardState();
}

class _MoviesCardState extends ConsumerState<MoviesCard> {
  // final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // this.onTap();
        print('object');
        // print('the screen is ${MediaQuery.of(context).size.width}');
        print('.....${this.widget.movieAlbum.to_movies}');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChoiceSelect(
              sendFrom: sendingFrom.fromMovie,
              Poster_url: widget.movieAlbum.poster_path,
            ),
          ),
        );
        //todo updating the url in the choiceselectprovider notifier. for the next page to make use of
        this.ref
            .read(ChoiceSelectMovieProvider.notifier)
            .updateUrl(url: widget.movieAlbum.to_movies);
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
                    widget.movieAlbum.poster_path,
                    fit: BoxFit.cover,
                    // height: double.infinity,
                    // width: double.infinity,
                  ),
                ),
              ),
            ),
            Expanded(flex: 2, child: Text('${widget.movieAlbum.title}')),
          ],
        ),
      ),
    );
  }
}

// //! delete this below
// class ChoiceCard extends ConsumerStatefulWidget {
//   const ChoiceCard({super.key, required this.listSpecificMovieAlbum});
//   // final MovieAlbum movieAlbum;
//   final ListSpecificMovieAlbum listSpecificMovieAlbum;

//   @override
//   ConsumerState<ChoiceCard> createState() => _ChoiceCardState();
// }

// class _ChoiceCardState extends ConsumerState<ChoiceCard> {
//   void updateDownloadProvider() {
//     this.ref
//         .read(downloadStream_movies_provider.notifier)
//         .updateUrl(url: widget.listSpecificMovieAlbum.to_video);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         print('movieCard.....................');
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => DownloadStream(
//               movie_poster_url: widget.listSpecificMovieAlbum.poster_path,
//             ),
//           ),
//         );
//         //! updating the downloadProvider url
//         this.updateDownloadProvider();
//       },
//       child: Container(
//         height: 113 * 2,
//         width: 112,
//         child: Column(
//           spacing: 5,
//           children: [
//             Expanded(
//               flex: 6,
//               child: ClipRRect(
//                 borderRadius: BorderRadiusGeometry.circular(10.0),
//                 child: Image.network(
//                   this.widget.listSpecificMovieAlbum.poster_path,
//                   fit: BoxFit.cover,
//                   // height: double.infinity,
//                   // width: double.infinity,
//                 ),
//               ),
//             ),
//             Expanded(flex: 2, child: Text('daddddddddddddddddffdddta')),
//           ],
//         ),
//       ),
//     );
//   }
// }

// //! delete this below
// class MoviesCar extends StatelessWidget {
//   const MoviesCar({super.key});
//   // final MovieAlbum movieAlbum;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => DownloadStream()),
//         );
//       },
//       child: Container(
//         height: 113 * 2,
//         width: 112,
//         child: Column(
//           spacing: 5,
//           children: [
//             Expanded(
//               flex: 6,
//               child: ClipRRect(
//                 borderRadius: BorderRadiusGeometry.circular(10.0),
//                 child: Image.asset(
//                   'assets/images/download.jpeg',
//                   fit: BoxFit.cover,
//                   // height: double.infinity,
//                   // width: double.infinity,
//                 ),
//               ),
//             ),
//             Expanded(flex: 2, child: Text('daddddddddddddddddffdddta')),
//           ],
//         ),
//       ),
//     );
//   }
// }
