import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:stream/data/sendingfrom.dart';
import 'package:stream/providers/movie_provider.dart';
import 'package:stream/providers/series_provider.dart';
import 'package:stream/widgets/movies_card.dart';

// // ignore: camel_case_types
// // enum sendingFrom { fromMovie, fromSeries }

// ignore: must_be_immutable
class ChoiceSelect extends ConsumerStatefulWidget {
  ChoiceSelect({super.key, this.sendFrom, required this.Poster_url});
  sendingFrom? sendFrom;
  //! i make use of the attriube 'sendFrom' to switch stateprovider
  String? Poster_url;

  @override
  ConsumerState<ChoiceSelect> createState() => _ChoiceSelectState();
}

class _ChoiceSelectState extends ConsumerState<ChoiceSelect> {
  @override
  Widget build(BuildContext context) {
    // // var notifier = this.ref.watch(ChoiceSelectProvider.notifier);
    //todo condition base on the value of sendFrom to select provider to listean to
    var ListingProvider = widget.sendFrom == sendingFrom.fromMovie
        ? this.ref.watch(ChoiceSelectMovieProvider)
        : this.ref.watch(ChoiceSelectSeriesProvider);

    // var listingProvider = this.ref.watch(ChoiceSelectMovieProvider);
    print('sending from : ${widget.sendFrom}');
    return Scaffold(
      appBar: AppBar(centerTitle: true),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // !image sitteing
              Container(
                height: 250.0,
                width: double.infinity,
                // color: Colors.amber,
                child: Hero(
                  tag: 'h1',
                  child: Image.network(widget.Poster_url!, fit: BoxFit.cover),
                ),
              ),
              ListTile(
                trailing: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.list_alt_outlined),
                ),
              ),
              Stack(
                children: [
                  //todo >>add lottie in the background
                  // // Image.network(widget.Poster_url!),
                  // Lottie.asset('assets/lotties/background.json'),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 8.0,
                    ),
                    //!na to know if in go work
                    child: ListingProvider.when(
                      data: (data) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(spacing: 11.0, children: data),
                      ),
                      error: (error, stackTrace) => Text('$error'),
                      loading: () => Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
