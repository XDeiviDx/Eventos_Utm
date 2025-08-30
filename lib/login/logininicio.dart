


import 'package:flutter/material.dart';
import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/incioeventos/routes.dart';
import 'package:flutter_practica/login/loginsecion.dart';
import 'package:flutter_practica/register/registerinicio.dart';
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
class LoginPage extends StatelessWidget {
  static String id="logininicio";
  
@override
Widget build(BuildContext context) {
  return SafeArea(

    child: Scaffold(
      backgroundColor: Colors.white,
      body: Center(


        child: Column(
          mainAxisAlignment: MainAxisAlignment.end, // Alinea el contenido hacia abajo
          children: [
            Image4(), // Agrega la imagen con el nuevo widget
            Expanded(//se utiliza para asegurarse de que el Align ocupe todo el espacio disponible, y Align se usa para alinear el contenedor hacia abajo en el centro de la pantalla.
              child: Align(
                alignment: Alignment.bottomCenter, // Alinea el contenido hacia abajo en el centro
                child: Container(
                  width: MediaQuery.of(context).size.width * 1, // Ancho del % de la pantalla
                   height: MediaQuery.of(context).size.height * 0.6, // Altura del 60% de la pantalla
                  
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
                      Padding(
                        padding: EdgeInsets.only( top:20.0 ,bottom: 8.0), // Margen solo en la parte inferior del texto
                        child: Text(
                          'Bienvenidos',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                            fontFamily: 'Mulish',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(height: 20), // Espacio entre textos
                      Text(
                        'Elige una de las \nsiguientes opciones',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontFamily: 'Mulish',
                          fontWeight: FontWeight.w300,
                          height: 1.2, // Ajusta el espacio entre líneas
                        ),
                      ),
                      SizedBox(height: 20.0),
                      
                      GestureDetector(
                        onTap: () {
                          // Agrega la acción que deseas ejecutar cuando se toque el botón "Iniciar sesión"
                          Navigator.push(context, 
                          MaterialPageRoute(builder: (context)=> Loginsecion()),
                          );
                          // Puedes agregar la navegación a la página de inicio de sesión aquí
                        },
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
                            child: Text(
                              'Iniciar sesión',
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
                        GestureDetector(
                          onTap: () {
                            // Agrega la acción que deseas ejecutar cuando se toque el botón "Registrarse"
                                                     Navigator.push(context, 
                          MaterialPageRoute(builder: (context)=> RegisterInicio()),
                          );
                            // Puedes agregar la navegación a la página de registro aquí
                          },
                          child: Container(
                            width: 300,
                            height: 60,
                            margin: EdgeInsets.only(top: 22),  // Ajusta el valor según sea necesario para la separación
                            child: Stack(
                              children: [
                                Container(
                                  width: 300,
                                  height: 60,
                                  decoration: ShapeDecoration(
                                    color: Color(0xFFD92525),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 105,
                                  top: 24,  // Ajusta el valor según sea necesario para la separación
                                  child: Text(
                                    'Registrarse',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontFamily: 'Nobile',
                                      fontWeight: FontWeight.w700,
                                      height: 0,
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
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}

class navigationbar extends StatefulWidget {
  const navigationbar({Key?key}): super(key:key);

  @override
  State <navigationbar> createState() =>  _navigationbarState();
}

class  _navigationbarState extends State<navigationbar> {
  int index =0;
  inicioevento ?MYBNB;

  
 @override
void initState() {
  MYBNB=inicioevento(currentIndex: (i){
    setState(() {
      index= i ;
    });
  });
  super.initState();
  
}
  




   @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MYBNB,
      body: rutas(index:index),

      
        
 
        
      
    );
  }

}
