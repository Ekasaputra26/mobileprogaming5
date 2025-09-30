import 'package:flutter/material.dart';

void main() {
  runApp(Mas_ka());
}

class Mas_ka extends StatelessWidget {
  const Mas_ka({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.blue,
            title: const Text(
                "Aplikasi pertamaku", style: TextStyle(color: Colors.white))
        ),
        body: ListView(

          children: [

            Container(width: 90, height: 90, color: Colors.red),
            // Container 1
            Container(width: 90, height: 90, color: Colors.blue),
            // Container 2
            Container(width: 90, height: 90, color: Colors.green),
            // Container 3
            Container(width: 90, height: 90, color: Colors.red),
            // Container 1
            Container(width: 90, height: 90, color: Colors.blue),
            // Container 2
            Container(width: 90, height: 90, color: Colors.green),
            // Container 3
            Container(width: 90, height: 90, color: Colors.red),
            // Container 1
            Container(width: 90, height: 90, color: Colors.blue),
            // Container 2
            Container(width: 90, height: 90, color: Colors.green),
            // Container 3
            Container(width: 90, height: 90, color: Colors.red),
            // Container 10
          ],

        ),
      ),
    );
  }
}

