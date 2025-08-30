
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

class NuevaContra extends StatefulWidget {
  static String id = "nueva_contra";

  @override
  _NuevaContraState createState() => _NuevaContraState();
}

class _NuevaContraState extends State<NuevaContra> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  String email = '';
  String codigo = '';
  String errorText = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Recupera el email y el código de los argumentos de la navegación
    final Map<String, dynamic> args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    if (args.containsKey('email')) {
      email = args['email'];
    }
    if (args.containsKey('codigo')) {
      codigo = args['codigo'];
    }
  }

  void validateAndSetNewPassword() async {
    String nuevaContra = passwordController.text;
    String confirmarContra = confirmPasswordController.text;

    if (nuevaContra.isNotEmpty && nuevaContra == confirmarContra) {
      setState(() {
        _isLoading = true;
        errorText = ''; // Reinicia el mensaje de error
      });

      try {
        // Obtiene el usuario actual
        User? user = FirebaseAuth.instance.currentUser;

        // Actualiza la contraseña del usuario
        await user!.updatePassword(nuevaContra);

        mostrarMensajeEnPantalla(context, "Contraseña actualizada con éxito");
        // Puedes agregar la navegación a la pantalla de inicio de sesión aquí si es necesario
        // Navigator.pushReplacementNamed(context, LoginSesion.id);
      } catch (e) {
        print('Error al establecer la nueva contraseña: $e');
        // Manejar errores y mostrar un mensaje adecuado
        setState(() {
          errorText = "Error al establecer la nueva contraseña. Por favor, inténtalo de nuevo.";
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      // Mensaje de error si las contraseñas no coinciden o están vacías
      setState(() {
        errorText = "Las contraseñas no coinciden o están vacías";
      });
    }
  }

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
                          padding: EdgeInsets.only(top: 10.0, bottom: 8.0, right: 55.0),
                          child: Text(
                            'Recuperacion \nde la contrasenia',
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
                    padding: EdgeInsets.only(top: 20.0, bottom: 00.0, right: 100.0),
                    child: Text(
                      'Ingresa tu nueva contraseña',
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

                  SizedBox(height: 45),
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
                                      hintText: 'Ingresa su nueva contraseña',
                                      border: InputBorder.none,
                                    ),
                                    style: TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w300,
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
                  SizedBox(height: 45),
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
                            ),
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
                                  colors: [
                                    Colors.black.withOpacity(0.11999999731779099),
                                    Color(0x00F5F5F5),
                                  ],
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
                                controller: confirmPasswordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  hintText: 'Verifique su contrasena',
                                  border: InputBorder.none,
                                ),
                                style: TextStyle(
                                  color: Color(0xFF999999),
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w300,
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

              SizedBox(height: 20.0),

              // Nuevo mensaje de error para contraseñas no coincidentes
              if (errorText.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 10.0),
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


                  SizedBox(height: 0),
                  // Botón de inicio de sesión
                  GestureDetector(
                    //onTap: validateAndLogin,
                    child: Container(
                      margin: EdgeInsets.only(top: 20),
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
                                  'Guardar',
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