import 'package:flutter/material.dart';


void main(){
  runApp(HaloDuniaku());
}

class HaloDuniaku extends StatelessWidget{
  const HaloDuniaku({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: Text("Aplikasi Pertamaku"),
        ),
        body: Center(
          child: Image(
              image: NetworkImage("https://tse1.mm.bing.net/th/id/OIP.rgpPzKlb-RtiE9tFws51kQHaE8?pid=Api&P=0&h=180")),
        ),

      ),
    );
  }
}