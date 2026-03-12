import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream/providers/bottomsheet_provider.dart';

/// Usage: Call `showDraggableBottomSheet(context);` from your widget.
void showDraggableBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.5,
      minChildSize: 0.25,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 129, 127, 127),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                SizedBox(height: 16),
                Icon(Icons.drag_handle, color: Colors.grey),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
                //! consumer provider have landed.....
                Consumer(
                  builder: (context, ref, child) {
                    var provider = ref.watch(bottomsheetprovider);
                    return Container(
                      child: provider.when(
                        data: (data) => Column(children: data),
                        error: (error, stackTrace) =>
                            Center(child: Text('$error')),
                        loading: () => CircularProgressIndicator(),
                      ),
                    );
                  },
                ),

                // Add more content here
              ],
            ),
          ),
        );
      },
    ),
  );
}

// // /// Usage: Call `showCustomModalBottomSheet(context);` from your widget.
// // void showCustomModalBottomSheet(BuildContext context) {
// //   showModalBottomSheet(
// //     context: context,
// //     backgroundColor: Colors.transparent, // for custom background
// //     isScrollControlled: true, // allows the sheet to take up more screen space
// //     builder: (context) => Container(
// //       height: MediaQuery.of(context).size.height * 0.75,
// //       decoration: const BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.only(
// //           topLeft: Radius.circular(20),
// //           topRight: Radius.circular(20),
// //         ),
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: const [
// //           ListTile(
// //             leading: Icon(Icons.share),
// //             title: Text('Share'),
// //           ),
// //           ListTile(
// //             leading: Icon(Icons.copy),
// //             title: Text('Copy'),
// //           ),
// //           // Add more items as needed
// //         ],
// //       ),
// //     ),
// //   );
// // }
