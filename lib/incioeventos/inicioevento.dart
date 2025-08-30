
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_practica/configuracion/notification_service.dart';

import 'package:flutter_practica/incioeventos/routes.dart';

import 'package:google_nav_bar/google_nav_bar.dart';


class inicioevento extends StatefulWidget {
  static String id = "inicioevento";
  final Function currentIndex;
final User? user = FirebaseAuth.instance.currentUser;
 inicioevento({Key? key, required this.currentIndex}) : super(key: key);

  @override
  State<inicioevento> createState() => _inicioeventoState();
}

class _inicioeventoState extends State<inicioevento> {
  int _selectedIndex = 0;

    @override
  void initState() {
    super.initState();
    // ignore: deprecated_member_use
    WillPopScope;
    checkAndUpdateUserData();
    initFirebaseMessaging();
  }

      Future<void> checkAndUpdateUserData() async {
    DocumentReference userDoc = FirebaseFirestore.instance.collection('Usuarios').doc(widget.user?.uid);
    DocumentSnapshot userDocSnapshot = await userDoc.get();
    if (!userDocSnapshot.exists) {
      await userDoc.set({
        'photoURL': widget.user?.photoURL ?? 'default_url',
        'displayName': widget.user?.displayName ?? 'Usuario Anónimo',
        'joinDate': DateTime.now(),
        'favoriteEventsCount': 0,
        'shareCount': 0,
        'facultad':"defecto",
        'email':widget.user?.email ?? 'email@unknown.com',
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
onWillPop: () async {
  if (_selectedIndex != 0) {
    setState(() {
      _selectedIndex = 0;
    });
    return false; // No salgas de la aplicación todavía
  } else {
    // Estás en el índice 0, muestra un diálogo de confirmación
    bool confirmExit = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('¿Quieres salir de la aplicación?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false); // No salir
            },
            child: Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true); // Salir
            },
            child: Text('Sí'),
          ),
        ],
      ),
    );

    if (confirmExit == true) {
      // Cierra la aplicación después de confirmar
      _selectedIndex = 0;
      SystemNavigator.pop();
    }

    return false; // No es necesario esperar el resultado de SystemNavigator.pop()
  }
},
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: rutas(index: _selectedIndex),
              ),
            ),
          ],
        ),
        
      bottomNavigationBar: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color.fromRGBO(0, 153, 41, 1),
                    width: 3.0,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
              child: Container(
                child: GNav(
                  tabBackgroundColor: Color.fromRGBO(242, 197, 61, 1),
                  padding: EdgeInsets.all(0),
                  tabs: [
                    _buildGButton(Icons.home, iconSize: 28, index: 0),
                    _buildGButton(Icons.search, iconSize: 28, index: 1),
                    _buildGButton(Icons.favorite, iconSize: 28, index: 2),
                    _buildGButton(Icons.settings, iconSize: 28, index: 3),
                  ],
                  selectedIndex: _selectedIndex,
                  onTabChange: (index) {
                      if (_selectedIndex != index) {
                        // Solo cambia el índice si no estás en el índice actual
                        setState(() {
                          _selectedIndex = index;
                        });
                      } else {
                        // Si estás en el índice actual, permite que el botón de retroceso cierre la aplicación
                        Navigator.of(context).pop();
                      }
                  },
                ),
              ),
              
            ),
          ],
        ),
      ),
      
    ),
    );
  }

  GButton _buildGButton(
    IconData icon, {
    required double iconSize,
    required int index,
  }) {
    return GButton(
      icon: icon,
      iconSize: iconSize,
      backgroundColor: Color.fromRGBO(242, 197, 61, 1),
      iconActiveColor: Color.fromRGBO(0, 153, 41, 1),
      iconColor: Color.fromRGBO(0, 153, 41, 1),
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
      borderRadius: BorderRadius.circular(10),
    );
  }

  /*static Future _background(RemoteMessage message) async {
  // Asegúrate de inicializar Flutter antes de hacer cualquier operación UI
  
  print("Handling a background message: ${message.messageId}");
  // Aquí puedes manejar el mensaje recibido
}

  static Future _onmessgehandler(RemoteMessage message) async {
  
  
  print("onmessgehandler: ${message.messageId}");
  
}
   static Future _onopen(RemoteMessage message) async {
 
  
  print("onopen: ${message.messageId}");
  
}


void initNotifications() async {
  await FirebaseMessaging.instance.requestPermission();
  String? token = await FirebaseMessaging.instance.getToken();
  await Firebase.initializeApp();
  print("FCM Token: $token");
FirebaseMessaging.onMessage.listen(_onmessgehandler);
FirebaseMessaging.onBackgroundMessage(_background);
FirebaseMessaging.onMessageOpenedApp.listen(_onopen);

  

}*/


  
}
