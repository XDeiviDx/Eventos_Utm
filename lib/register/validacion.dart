import 'package:flutter/material.dart';
import 'package:flutter_practica/login/logincredenciales.dart';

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



class validacion extends StatefulWidget {
  static String id = "validadcion";

  @override
  _validacionState createState() => _validacionState();
}

class _validacionState extends State<validacion > {
  final TextEditingController emailController = TextEditingController();
  bool _isLoading = false;
    bool _mostrarMensajeEspera = false;




  void mostrarMensajeEnPantalla(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: Duration(seconds: 2),
      ),
    );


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
                            'Verificacion \ndel Correo',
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
                    padding: EdgeInsets.only(top: 50.0, bottom: 40.0,left: 20,right: 20),
                    child: Text(
                      'Para completar el registro se enviara un link para la confirmacion del email \n\nUna vez confirmado podra seguir con el proceso de registro ',
                    
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 17,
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


                      ],
                    ),
                  ),

                  SizedBox(height: 80),
                  // Botón de inicio de sesión
              GestureDetector(
                                        onTap: () {
                          // Acción a realizar cuando se toque el botón (añadir aquí)
                          // Por ejemplo: Navigator.pushNamed(context, 'nueva_pantalla');
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => LoginCredenciales()),
);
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
                             'Iniciar Sesion',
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