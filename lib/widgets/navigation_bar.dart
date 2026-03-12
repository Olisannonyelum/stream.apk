import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/data/validatornotitifier_statenotifier.dart';
import 'package:stream/pages/home_page.dart';

class NavigationBarwittState extends ConsumerWidget {
  const NavigationBarwittState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var is_dark = ref.watch(light_dark_mode);
    return ValueListenableBuilder(
      valueListenable: navigationBarController,
      builder: (context, value, child) {
        return NavigationBar(
          height: 60.0,
          //! bottomnavigationBar
          backgroundColor: is_dark == true
              ? const Color.fromARGB(0, 23, 22, 22)
              : const Color.fromARGB(0, 255, 255, 255),
          indicatorColor: Colors.grey,
          selectedIndex: navigationBarController.value,
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(
              icon: Icon(Icons.download_for_offline),
              label: 'Downloads',
            ),
          ],
          onDestinationSelected: (value) {
            print(value);
            navigationBarController.value = value;
            value == 1
                ? Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DownloadedWidget()),
                  )
                : Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
          },
        );
      },
    );
  }
}

// // class delete_this extends StatelessWidget {
// //   const delete_this({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: EdgeInsets.symmetric(horizontal: 5.0),
// //       child: Column(
// //         children: [
// //           Container(
// //             height: 690,
// //             child: SingleChildScrollView(
// //               child: Wrap(
// //                 spacing: 6.0,
// //                 // children: this
// //                 //     .movies, //! from mixing use future builder on this
// //                 children: [
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   MoviesCar(),
// //                   // MoviesCar(),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           SizedBox(height: 20.0),
// //           Container(
// //             // height: 10.0,
// //             child: Center(
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Icon(Icons.arrow_back_sharp),
// //                   SizedBox(width: 10),
// //                   Text('page'),
// //                   SizedBox(width: 10),
// //                   Icon(Icons.arrow_forward_sharp),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
