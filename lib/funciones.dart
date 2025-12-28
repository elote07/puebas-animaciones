import 'package:flutter/material.dart';
import 'dart:math';
// importar gif en assets (do not import assets as packages)
// Use Image.asset('assets/gato_besito.gif') in the widget and declare the file under the `assets:` section in pubspec.yaml

//  Es el sobre. El widget completo
class sobre extends StatefulWidget {
  const sobre({super.key});
  @override
  State<sobre> createState() => _sobreState();
}
// Estado del sobre. donde va la lógica, La clase que maneja el estado
class _sobreState extends State<sobre> {

  //Va a medir el progreso del arrastre, de entre 0 y 1 después
  double _dragProgreso = 0.0;
  //Es para saber qué cara se esta viendo y cual mostrar
  bool _verAtras = false;

  //SOBRE BASE
  Widget _sobreBase({required Widget child}) {
    return Container(
      width: 300,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        // borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.red.shade300.withOpacity(0.25),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Center(
        child: child,
      ),
    );
  }
  //CARA DE ATRÁS
  Widget _caraDetras() {
    return _sobreBase(
      child: Image.asset(
        'lib/assets/blue_ribbon1.png',
      ),
      //despapaye
    );
  }
  //CARA FRONTA (con la solapa)
  Widget _caraFrente() {
    return _sobreBase(
      child: Image.asset(
        'lib/assets/flipped_blue_ribbon1.png',
      ),
      // Aquí puedes agregar el contenido de la cara frontal del sobre
    );
  }

  //Armar el widget completo
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(

            // Osea: "mientras el dedo se mueve"
            onHorizontalDragUpdate: (details) {
              setState(() {

                _dragProgreso += details.delta.dx / 300; // 300 = ancho del sobre , delta.dx = cambio en x desde el último evento
                _dragProgreso = _dragProgreso.clamp(0.0, 1.0); //clamp es para limitar el valor (entre 0.0 y 1.0)

                // decidir qué cara mostrar dependiendo del progreso
                _verAtras = _dragProgreso > 0.5; // si pasó la mitad, mostrar atrás
              });
            },

            // Osea, cuando suelta el dedo
            onHorizontalDragEnd: (_) {
              setState(() {
                // si pasó la mitad, termina de girar
                if (_dragProgreso > 0.5) {
                  _dragProgreso = 1.0;
                  _verAtras = true;
                } 
                // si no, regresa
                else {
                  _dragProgreso = 0.0;
                  _verAtras = false;
                }
              });
            },

            child: Transform(
              alignment: Alignment.center,

              //rotación según el progreso del arrastre
              transform: Matrix4.rotationY(pi * _dragProgreso)
                ..setEntry(3, 2, 0.001), //para la perspectiva 3D

              //Esto es para mostrar la cara correcta según el progreso
              child: !_verAtras
                  ? _caraFrente()

                  //y cuando pasa la mitad, se voltea la cara de atrás
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(pi),
                      child: _caraDetras(),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
