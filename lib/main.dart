import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stream/data/validatornotitifier_statenotifier.dart';
import 'package:stream/konstants/constant.dart';
import 'package:stream/pages/choice_select.dart';
import 'package:stream/pages/download_stream.dart';
import 'package:stream/pages/home_page.dart';
import 'package:stream/pages/streamTesting.dart';
import 'package:stream/pages/welcompage.dart';

//todo
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.iniThemeMode();
  }

  void iniThemeMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(APPKonstant.THEME_MODE);
    print('the value is $repeat');
    ref.watch(light_dark_mode.notifier).update((state) => repeat ?? true);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        var is_dark = ref.watch(light_dark_mode);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: is_dark == true ? Brightness.dark : Brightness.light,
          ),
          home: Welcompage(), //HomePage(), //
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:stream/pages/home_page.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(

//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: HomePage(),
//     );
//   }
// }
