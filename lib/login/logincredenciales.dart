import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/login/loginsecion.dart';
//import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/login/olvidocontra.dart';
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
void mostrarMensajeEnPantalla(BuildContext context, String mensaje) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(mensaje),
      duration: Duration(seconds: 2), // Puedes ajustar la duración del mensaje
    ),
  );
}

class LoginCredenciales extends StatefulWidget {
  static String id = "LoginCredenciales";
  

  @override
  _LoginCredencialesState createState() => _LoginCredencialesState();
}

class _LoginCredencialesState extends State<LoginCredenciales> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String errorText = '';
  bool _isLoading = false;

Future<void> authenticateWithFirebase(String email, String password) async {
  try {
    setState(() {
      _isLoading = true;
      errorText = ''; // Resetea el mensaje de error
    });
    UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (userCredential.user != null && userCredential.user!.emailVerified) {
      print('Inicio de sesión exitoso');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => inicioevento(currentIndex: (index) {
          setState(() {});
        })),
      );
    } else {
      setState(() {
        errorText = 'Verifica tu correo electrónico antes de iniciar sesión';
      });
    }
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      setState(() {
        errorText = 'No se encontró una cuenta con ese correo electrónico';
      });
    } else if (e.code == 'wrong-password') {
      setState(() {
        errorText = 'Contraseña incorrecta';
      });
    } else {
      setState(() {
        errorText = 'Error en el inicio de sesión';
      });
    }
  } catch (e) {
    print('Error en el inicio de sesión ');
    setState(() {
      errorText = 'Ocurrió un error inesperado. Por favor, inténtalo de nuevo.';
    });
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}

Future<void> validateAndLogin() async {
  String email = emailController.text;
  String password = passwordController.text;

  if (email.isEmpty || password.isEmpty) {
    setState(() {
      errorText = email.isEmpty 
          ? 'El campo de correo electrónico está vacío'
          : 'El campo de contraseña está vacío';
    });
  } else {
    authenticateWithFirebase(email, password);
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
                          Navigator.push(context, 
                          MaterialPageRoute(builder: (context)=> Loginsecion()),
                          );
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
                  Padding(
                    padding: EdgeInsets.only(top: 20.0, bottom: 50.0, right: 100.0),
                    child: Text(
                      'Ingresa tus credenciales',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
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
                  SizedBox(height: 40),
                  // Nuevo campo de contraseña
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
                                    controller: passwordController,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      hintText: 'Ingresa tu contraseña',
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
                                      if (errorText.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 20.0),
                        child: Text(
                          errorText,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontFamily: 'Mulish',
                            fontWeight: FontWeight.w700,
                            height: 0,
                          ),
                        ),
                      ),
                  SizedBox(height: 20.0),
                  // Botón de "¿Olvidaste tu contraseña?" con padding
                  GestureDetector(
                    onTap: () {
                      // Acción a realizar cuando se toque el botón
                      // Puedes agregar la navegación a la pantalla de recuperación de contraseña aquí
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen()));
                      // En este ejemplo, solo mostraré un mensaje
                      Navigator.push(context, MaterialPageRoute(builder: 
                      (context) => OlvidoContra()));
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 20.0,bottom: 10.0),
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: TextStyle(
                          color: Color(0xFF06B2D9),
                          fontSize: 17,
                          fontFamily: 'Mulish',
                          fontWeight: FontWeight.w700,
                          height: 0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 0),
                  // Botón de inicio de sesión
GestureDetector(
  onTap: validateAndLogin,
  child: Container(
    margin: EdgeInsets.only(top: 18),
    width: 300,
    height: 60,
    decoration: ShapeDecoration(
      color: Color(0xFFD92525),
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
              'Inicio de sesión',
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

