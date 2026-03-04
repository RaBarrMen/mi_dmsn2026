import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 236, 205, 33),
          title: Center(child: Text('Skibidi Toilet App', style: TextStyle(color: Colors.blue),)),
        ),
        body: Center(
          child: Text('Contador de Skibidi Toilets $contador', 
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),)
        ),
        backgroundColor: Color.fromARGB(255, 26, 0, 0),
        floatingActionButton: FloatingActionButton.extended(
          label: Text('Apachurrale'), 
          icon: Icon(Icons.ads_click),
          onPressed: (){
            contador++;
            print(contador);
            setState(() {});
          }
        ),
      ),
    );
  }
}