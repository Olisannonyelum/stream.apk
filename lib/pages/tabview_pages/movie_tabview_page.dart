//todo

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/providers/movie_provider.dart';

class MovieTabviewPage extends ConsumerStatefulWidget {
  const MovieTabviewPage({super.key});

  @override
  ConsumerState<MovieTabviewPage> createState() => _MovieTabviewPageState();
}

class _MovieTabviewPageState extends ConsumerState<MovieTabviewPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('change made');
  }

  //!assingning value to url in notifier before triggering
  void getNext() {
    this.ref.read(movieProvider.notifier).getNextPage();

    print('object');
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(movieProvider.notifier);
    final moviesAsync = ref.watch(movieProvider);
    // final movie = ref.watch(movieProvider.notifier);

    return ref
        .watch(movieProvider)
        .when(
          //! data section
          data: (movies) => SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.fromLTRB(5.0, 10.0, 5.0, 0.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Wrap(spacing: 6.0, children: movies),
                    SizedBox(height: 15.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: notifier.getPreviousPage,
                          icon: Icon(Icons.arrow_back_ios),
                        ),
                        SizedBox(width: 10),
                        //todo : let this button be able to refres the app
                        IconButton(
                          onPressed: () => notifier.getData(),
                          icon: Icon(Icons.refresh_outlined),
                        ),
                        SizedBox(width: 10),
                        IconButton(
                          onPressed: () {
                            getNext();
                          }, //notifier.getNextPage,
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

// import 'package:flutter/material.dart';

// class MovieTabviewPage extends StatelessWidget {
//   const MovieTabviewPage({
//     super.key,
//     required this.getData,
//     required this.movies,
//     required this.next,
//   });
//   final  next;
//   final Future<void> getData;
//   final List<Widget> movies;

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 5.0),
//         child: Center(
//           child: Column(
//             children: [
//               FutureBuilder(
//                 future: this.getData, //!future builder
//                 builder: (context, asyncSnapshot) {
//                   if (asyncSnapshot.connectionState ==
//                       ConnectionState.waiting) {
//                     return CircularProgressIndicator();
//                   } else if (asyncSnapshot.connectionState ==
//                       ConnectionState.done) {
//                     return Wrap(
//                       spacing: 6.0,
//                       children: this
//                           .movies, //! from mixing use future builder on this
//                       // children: [
//                       // MoviesCard(),
//                       // MoviesCard(),
//                       // MoviesCard(),
//                       // MoviesCard(),
//                       // ],
//                     );
//                   } else {
//                     return Center(child: Text('loading'));
//                   }
//                 },
//               ),
//               SizedBox(height: 15.0),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.arrow_back_sharp),
//                   SizedBox(width: 10),
//                   Text('page'),
//                   SizedBox(width: 10),
//                   IconButton.filled(
//                     onPressed: () {
//                       this.next();
//                     },
//                     icon: Icon(Icons.arrow_forward_sharp),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 15.0),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
