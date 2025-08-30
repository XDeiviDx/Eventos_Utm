
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';




class Image4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width *0.88,
          height: MediaQuery.of(context).size.height * 0.35,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/img/logo 1.png"),
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    );
  }
}



class OlvidoContra extends StatefulWidget {
  static String id = "olvido_contra";

  @override
  _OlvidoContraState createState() => _OlvidoContraState();
}

class _OlvidoContraState extends State<OlvidoContra> {
  final TextEditingController emailController = TextEditingController();
  bool _isLoading = false;
   bool _codigoEnviado = false;
   Timer? _timer;
    int _counter = 30;
    bool _puedeReenviarCodigo = true;
    bool _mostrarMensajeEspera = false;
  void sendResetEmail() async {
    String email = emailController.text;

    if (email.isNotEmpty && _puedeReenviarCodigo) {
      setState(() {
        _isLoading = true;
        _puedeReenviarCodigo = false; // Desactiva el botón de reenviar código
      });

      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

        // Marca que el código ha sido enviado ANTES de iniciar el temporizador
        _codigoEnviado = true;

        mostrarMensajeEnPantalla(context, "Se ha enviado un correo electrónico para restablecer la contraseña a $email");

        // Cancela el temporizador actual si está activo
        if (_timer != null && _timer!.isActive) {
          _timer!.cancel();
        }

        // Inicia el temporizador de 30 segundos para reenviar el código
        _timer = Timer.periodic(Duration(seconds: 1), (timer) {
          setState(() {
            if (_counter > 0) {
              _mostrarMensajeEspera = true; // Muestra el mensaje de espera mientras el contador está en marcha
              _counter--;
            } else {
              // Si el contador llega a 0, cancela el temporizador y permite reenviar el código
              timer.cancel();
              _codigoEnviado = false;
              _counter = 30;
              _puedeReenviarCodigo = true; // Reactiva el botón de reenviar código después de completar los 30 segundos
              _mostrarMensajeEspera = false; // Oculta el mensaje completo de espera
            }
          });
        });
      } catch (e) {
        print('Error al enviar el correo electrónico de restablecimiento de contraseña: $e');
        mostrarMensajeEnPantalla(context, "Error al enviar el correo electrónico. Por favor, inténtalo de nuevo.");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      mostrarMensajeEnPantalla(context, "El campo de correo electrónico no puede estar vacío o espera a que termine el tiempo de espera antes de reenviar el código");
    }
  }

  void reenviarCodigo() {
    // Lógica para reenviar el código (puedes llamar sendResetEmail u otra función según tu necesidad)
    sendResetEmail();
  }

  void mostrarMensajeEnPantalla(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: Duration(seconds: 2),
      ),
    );

    // Cancela el temporizador si está activo
    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
    }
  }
@override
Widget build(BuildContext context) {
  return SafeArea(
    child: Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image4(),
            Container(
              width: MediaQuery.of(context).size.width * 1,
               height: MediaQuery.of(context).size.height * 0.62,
              padding: EdgeInsets.all(20.0),
              decoration: ShapeDecoration(
                color: Color(0xFFF2E6E6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(45),
                    topRight: Radius.circular(45),
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.only(top: 20.0, bottom: 8.0, right: 4.0, left: 1.0),
                        icon: Icon(Icons.arrow_back),
                        onPressed: () {
                          // Acción a realizar al retroceder (añadir aquí)
                          Navigator.pop(context);
                        },
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 0.0, bottom: 8.0, right: 55.0),
                          child: Text(
                            'Recuperacion \nde la contraseña',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 30,
                              fontFamily: 'Mulish',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 50.0, bottom: 50.0),
                    child: Text(
                      'Por Favor ingresa tu correo registrado',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'Nobile',
                        fontWeight: FontWeight.w500,
                        height: 0,
                      ),
                    ),
                  ),
                  // Nuevo campo de correo electrónico
                  Container(
                    width: 300,
                    height: 50,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: 300,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x3F000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 4),
                                  spreadRadius: 0,
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 300,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment(0.00, -1.00),
                                      end: Alignment(0, 1),
                                      colors: [Colors.black.withOpacity(0.11999999731779099), Color(0x00F5F5F5)],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: 300,
                            height: 50,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 1, color: Color(0xFF999999)),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: emailController,
                                    decoration: InputDecoration(
                                      hintText: 'Ingresa tu correo',
                                      border: InputBorder.none,
                                    ),
                                    style: TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                      height: 0.09,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 110),
                  // Botón de inicio de sesión
              GestureDetector(
                onTap:  _mostrarMensajeEspera ? null : () {
                  if (_codigoEnviado) {
                    // Muestra un mensaje adicional después de que el código ha sido enviado
                    mostrarMensajeEnPantalla(context, "Si no has recibido el código, pulsa 'Reenviar Código' después de 30 segundos.");
                  } else {
                    // Envía el código por primera vez
                    sendResetEmail();
                  }
                },
                child: Container(
                  margin: EdgeInsets.only(top: 0),
                  width: 300,
                  height: 60,
                  decoration: ShapeDecoration(
                    color: _mostrarMensajeEspera ? Colors.grey : Color(0xFFD92525),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Center(
                    child: _isLoading
                        ? CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          )
                        : Text(
                            _mostrarMensajeEspera ? 'Reenviar Código' : 'Enviar Código',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontFamily: 'Nobile',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
              if (_mostrarMensajeEspera)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    "Si no has recibido el link de restauración, pulsa 'Reenviar Código' después de $_counter segundos.",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                      fontFamily: 'Nobile',
                   ),
                  ),
                ),
              
            ],
          ),
        ),
          ],
      ),
    ),
  ),
    );
  }
}