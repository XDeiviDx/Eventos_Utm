// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_practica/acerca/comousar.dart';
import 'package:flutter_practica/acerca/privacidad.dart';
import 'package:flutter_practica/acerca/soporte.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Acerca'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        children: <Widget>[
          _customListTile(
            context, 
            'Privacidad', 
            () => Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => Privacidad(eventoId: 'id', esAdmin: true),
              ),
            ),
          ),
                    _customListTile(
            context, 
            'Sugerir Mejoras', 
            () => Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => Privacidad(eventoId: 'id', esAdmin: true),
              ),
            ),
          ),
                    _customListTile(
            context, 
            'Como usar la app' ,
            () => Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => comousar(eventoId: 'id', esAdmin: true),
              ),
            ),
          ),
                              _customListTile(
            context, 
            'Calificanos', 
            () => Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => Privacidad(eventoId: 'id', esAdmin: true),
              ),
            ),
          ),
                              _customListTile(
            context, 
            'Soporte', 
            () => Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => Soporte(eventoId: 'id', esAdmin: true),
              ),
            ),
          ),
          

          // Agrega aquí los otros elementos de la lista con su respectiva navegación
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Text(
              'Versión 1.0.0 (123456)',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 16.0,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _customListTile(BuildContext context, String title, VoidCallback onTap) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Amaranth',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFFF2C53D),
                  size: 20.0,
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 2.65,
          decoration: BoxDecoration(color: Color(0xFF0B8C38)),
        ),
      ],
    );
  }
  Future<void> abrirPlayStore() async {
  const url = 'https://play.google.com/store/apps/details?id=com.example.tuapp';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'No se pudo abrir la URL $url';
  }
}
}