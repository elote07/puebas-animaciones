import 'package:flutter/material.dart';
import '../funciones.dart';

class home_page extends StatelessWidget {
  const home_page({super.key});
  

  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      backgroundColor: Colors.red[100],
      body: Center(
        
        //llamar a funciones.dart

        child: const sobre(),

        ),
    );
  }
}