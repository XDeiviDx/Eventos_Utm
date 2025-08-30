import 'package:flutter/material.dart';

import 'dart:async';

import 'package:flutter_practica/infoeventos/adminevent.dart';



class ConfirmacionCambiosPage extends StatefulWidget {

    final Map<String, dynamic> evento;
  final Function() actualizarPage1;

  ConfirmacionCambiosPage({required this.evento, required this.actualizarPage1});
  @override
  _ConfirmacionCambiosPageState createState() => _ConfirmacionCambiosPageState();
}

class _ConfirmacionCambiosPageState extends State<ConfirmacionCambiosPage> {
  @override
  void initState() {
    super.initState();
    // Inicia un temporizador para navegar después de 3 segundos (puedes ajustar el tiempo según tus necesidades)
    Timer(Duration(seconds: 3), () {

Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => adminevent(
      evento: widget.evento,
      actualizarPage1: widget.actualizarPage1,
    ),
  ),
);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cambios Guardados'),
      ),
      body: Center(
        child: Text('Los cambios se han guardado correctamente.'),
      ),
    );
  }
}