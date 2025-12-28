import 'package:flutter/material.dart';
import 'package:tarjeta_bonita/vistas/home_page.dart';

void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AAAAAAAAAAAAAAAAAAAAAAAAAAAA',
      debugShowCheckedModeBanner: false,
      home: const home_page(),
    );
  }
}
