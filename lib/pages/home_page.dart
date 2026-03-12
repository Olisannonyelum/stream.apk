import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stream/data/validatornotitifier_statenotifier.dart';
import 'package:stream/konstants/constant.dart';
import 'package:stream/mixining/add_movie_mixing.dart';
import 'package:stream/pages/tabview_pages/movie_tabview_page.dart';
import 'package:stream/pages/tabview_pages/series_tabview_page.dart';
import 'package:stream/widgets/navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin, AddMovieMixing {
  // final _select = 1;
  late TabController _tabController;

  @override
  void initState() {
    this._tabController = TabController(length: 2, vsync: this);
    // this.getData();
    super.initState();
  }

  @override
  void dispose() {
    // todo: implement dispose
    this._tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // List<Widget> navigations_screens = [];

    return Scaffold(
      //!appBar
      appBar: AppBar(
        leadingWidth: 40.0,
        automaticallyImplyLeading: false,
        leading: Container(
          padding: EdgeInsets.fromLTRB(10.0, 0.0, 0.0, 0.0),
          child: Image.asset('assets/images/lunch_icons/video.png'),
        ),
        title: Text('STREAM', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        bottom: TabBar(
          controller: this._tabController,
          tabs: [
            Text('Movies'),
            Text('Series'),
            // Tab(icon: Icon(Icons.movie_creation)),
            // Tab(icon: Icon(Icons.movie_creation)),
            // Tab(icon: Icon(Icons.movie_creation)),
          ],
        ),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              var is_dark = ref.watch(light_dark_mode);

              return IconButton(
                onPressed: () async {
                  ref.read(light_dark_mode.notifier).update((state) => !state);
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  await prefs.setBool(
                    APPKonstant.THEME_MODE,
                    ref.read(light_dark_mode),
                  );
                  print('the mode ${APPKonstant.THEME_MODE}');
                },

                icon: is_dark == true
                    ? Icon(Icons.light_mode)
                    : Icon(Icons.mode_night),
              );
            },
          ),
        ],
      ),

      body: TabBarView(
        //! body here
        controller: this._tabController,
        children: [
          MovieTabviewPage(), //todo
          SeriesTabviewPage(),
        ],
      ),

      bottomNavigationBar: NavigationBarwittState(),
    );
  }
}

class DownloadedWidget extends StatelessWidget {
  const DownloadedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, centerTitle: true),
      body: Center(child: Text('No download page yet')),
      bottomNavigationBar: NavigationBarwittState(),
    );
  }
}
