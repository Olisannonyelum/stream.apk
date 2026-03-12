import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:stream/pages/home_page.dart';

class Welcompage extends StatelessWidget {
  const Welcompage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset('assets/lotties/welcome.json', width: 300.0),
              Text('welcome to stream'),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Text('Login'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(300.0, 40.0),
                  backgroundColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
