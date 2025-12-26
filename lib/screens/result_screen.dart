import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String result;
  final bool isUzbek;
  ResultScreen({required this.result, required this.isUzbek});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isUzbek ? "Natija" : "Result")),
      body: Center(
        child: Text(
          "${isUzbek ? 'Aniqlangan:' : 'Detected:'} $result",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
