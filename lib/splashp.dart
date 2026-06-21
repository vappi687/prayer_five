import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:prayer_five/prayer.dart';


class Splashp extends StatelessWidget {
  const Splashp({super.key});

  @override
  Widget build(BuildContext context) {
     Future.delayed(Duration(seconds: 3),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Prayer(),));
    },);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 2, 76, 5),
      body: Center(
        child: Lottie.asset("assets/Quran.json"),
      ),
    );
  }
}