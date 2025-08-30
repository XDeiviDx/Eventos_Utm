import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_practica/incioeventos/inicioevento.dart';
//import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/register/registroingreso.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Image4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width * 0.88,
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

class RegisterInicio extends StatefulWidget {
  static String id = "registerinicio";

  @override
  _RegisterInicioState createState() => _RegisterInicioState();
}

class _RegisterInicioState extends State<RegisterInicio> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _googleLoading = false;

  Future<void> _signInWithGoogle(BuildContext context) async {
    try {
      setState(() {
        _googleLoading = true;
      });

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        setState(() {
          _googleLoading = false;
        });
        return;
      }

      // Muestra un diálogo para que el usuario elija la cuenta
      await _showAccountPickerDialog();

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential authResult = await _auth.signInWithCredential(credential);
      final User? user = authResult.user;

      if (user != null) {
        print('Autenticado con Google: ${user.displayName}');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => inicioevento(
              currentIndex: (index) {
                // Puedes agregar lógica de manejo de índices aquí si es necesario
              },
            ),
          ),
        );
      } else {
        print('Error en la autenticación con Google');
      }
    } catch (error) {
      print('Error en la autenticación con Google: $error');
    } finally {
      setState(() {
        _googleLoading = false;
      });
    }
  }

  Future<void> _showAccountPickerDialog() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signInSilently();

    if (googleUser != null) {
      await GoogleSignIn().signOut();
    }


  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image4(),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 1,
                    height: MediaQuery.of(context).size.height * 0.6,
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
                                Navigator.pop(context);
                              },
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 10.0, bottom: 8.0, right: 55.0),
                                child: Text(
                                  'Bienvenido',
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
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: 20.0, bottom: 0.0, right: 185.0),
                            child: Text(
                              'Comencemos',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                                fontFamily: 'Mulish',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 0),
                        Padding(
                          padding: EdgeInsets.only(top: 00.0, bottom: 70.0, right: 100.0),
                          child: Text(
                            'Regístrate para estar pendiente de los eventos UTM',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                              fontFamily: 'Nobile',
                              fontWeight: FontWeight.w500,
                              height: 0,
                            ),
                          ),
                        ),
                        SizedBox(height: 0.0),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => RegistroIngreso()),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.only(top: 30),
                            width: 300,
                            height: 50,
                            decoration: ShapeDecoration(
                              color: Color(0xFFD92525),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Continuar con correo electrónico',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontFamily: 'Nobile',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 5.0),

                        GestureDetector(
                          onTap: () {
                            _signInWithGoogle(context);
                          },
                          child: Container(
                            margin: EdgeInsets.only(top: 18),
                            width: 300,
                            height: 50,
                            decoration: ShapeDecoration(
                              gradient: LinearGradient(
                                begin: Alignment(0.00, -1.00),
                                end: Alignment(0, 2),
                                colors: [Colors.black.withOpacity(0.12), Color(0x00F5F5F5)],
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Center(
                              child: _googleLoading
                                  ? CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                                    )
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/img/logo_google.png',
                                          width: 30,
                                          height: 30,
                                        ),
                                        SizedBox(width: 10.0),
                                        Text(
                                          'Continuar con Google ',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13,
                                            fontFamily: 'Nobile',
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        SizedBox(height: 100.0),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
