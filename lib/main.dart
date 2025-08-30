

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_practica/configuracion/notification_service.dart';




import 'package:flutter_practica/firebase_options.dart';
import 'package:flutter_practica/incioeventos/inicioevento.dart';
 // Importa la página de inicio
import 'package:flutter_practica/login/logininicio.dart';
//import 'package:flutter_practica/configuracion/notification_service.dart';
import 'package:timezone/data/latest.dart' as tz; // Importa para la inicialización de la zona horaria


void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa la zona horaria
  tz.initializeTimeZones();
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// ... dentro de tu función main() o initState()
var initializationSettingsAndroid = AndroidInitializationSettings('app_icon');
var initializationSettings = InitializationSettings(android: initializationSettingsAndroid);
await flutterLocalNotificationsPlugin.initialize(initializationSettings);
 
  // Las demás inicializaciones pueden permanecer asincrónicas

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

initFirebaseMessaging();

    runApp(MyApp());

}








class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'AvenirLTstd',
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        primaryIconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),
      home: AuthenticationWrapper(), // Utiliza AuthenticationWrapper como el widget principal
    );
  }
}

class AuthenticationWrapper extends StatefulWidget {
  @override
  _AuthenticationWrapperState createState() => _AuthenticationWrapperState();
}

class _AuthenticationWrapperState extends State<AuthenticationWrapper> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Muestra un indicador de carga mientras se verifica el estado de autenticación
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          // Maneja errores si los hay
          return Scaffold(
            body: Center(
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        } else if (snapshot.hasData) {
          // Si el usuario está autenticado, muestra la página de inicio
          return inicioevento(currentIndex: () {});
        } else {
          // Si el usuario no está autenticado, muestra la página de inicio de sesión
          return LoginPage();
        }
      },
    );
  }
}