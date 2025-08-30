import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter_practica/configelemt/about.dart';
import 'package:flutter_practica/configelemt/ayuda.dart';
import 'package:flutter_practica/configelemt/centronotificaciones.dart';
import 'package:flutter_practica/configelemt/cuenta.dart';

import 'package:flutter_practica/login/loginsecion.dart';
import 'package:intl/intl.dart';


class Page4 extends StatefulWidget {
  const Page4({Key? key}) : super(key: key);

  @override
  _Page4State createState() => _Page4State();
}

class _Page4State extends State<Page4> {
  User? user = FirebaseAuth.instance.currentUser;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  late DocumentReference userDoc;

  @override
  void initState() {
    super.initState();
    userDoc = firestore.collection('Usuarios').doc(user!.uid);
    
  }



  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
                              Navigator.push(context, 
                          MaterialPageRoute(builder: (context)=> Loginsecion()),
                          ); // O ajustar según la lógica de navegación de tu app
  }
AppBar appBar = AppBar(
      // ... tus otros atributos del AppBar, como título, acciones, etc.
);
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0.0),
child: appBar,
      ),
      body: SingleChildScrollView(
        child: StreamBuilder<DocumentSnapshot>(
          stream: userDoc.snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.active) {
              if (snapshot.hasError) {
                return Text("Error: ${snapshot.error}");
              }
              if (!snapshot.hasData || !snapshot.data!.exists) {
                return Text("No hay datos de usuario disponibles");
              }
              var userData = snapshot.data!.data() as Map<String, dynamic>;
              return _buildUserInterface(userData);
            }
            return CircularProgressIndicator();
          },
        ),
      ),
    );
  }

  Widget _buildUserInterface(Map<String, dynamic> userData) {
    // Aquí construyes la interfaz de usuario utilizando los datos de 'userData'
  String formattedDate = userData['joinDate'] != null 
      ? DateFormat('yyyy-MM-dd').format(userData['joinDate'].toDate())
      : 'Unknown date';
String userEmail = userData['email'] ?? 'No email available';
String userFaculty = userData['facultad'] ?? 'Facultad no especificada';
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: Colors.white),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: CircleAvatar(
              backgroundImage: NetworkImage(userData['photoURL'] ?? 'https://via.placeholder.com/140x118'),
              radius: 50, // Tamaño del avatar
            ),
          ),
          Positioned(
            width: MediaQuery.of(context).size.width,
            child: Container(
            
  width: 360,
  height: 118,
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment(1.00, 0.00),
      end: Alignment(-1, 0),
                  colors: [
              Color(0xFFA4BF42), // Color A4BF42 opaco
              Color(0xFFA4BF42).withOpacity(0) // Color A4BF42 transparente
            ],
    ),
  ),

          )),
                    Positioned(
            left: 0,
            top: 100,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 60,
              decoration: BoxDecoration(
                color: Color(0xFF0B8C38),
                border: Border.all(color: Color(0xFF0B8C38), width: 1),
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 115,
            child: Text(
              userData['displayName'], // Nombre del usuario
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          // Similar para el contador de favoritos y otros datos...
      Positioned(
        left: 285, // Ajustar según la posición deseada
        top: 160,  // Ajustar según la posición deseada
        child: Container(
          width: 200,
          height: 50,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFFF2C53D),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                    border: Border.all(width: 1),
                  ),
                ),
              ),
              Positioned(
                left: 25.66,
                top: 6,
                child: Container(
                  width: 100,
                  height: 45,
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '${userData['favoriteEventsCount']}', // Valor dinámico del contador
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Favoritos',
                        style: TextStyle(
                          color: Color(0xFF007DED),
                          fontSize: 12,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w500,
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
      Positioned(
        left: 285, // Ajustar según la posición deseada
        top: 208,  // Ajustar según la posición deseada
        child: Container(
          width: 200,
          height: 50,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFFF2C53D),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                    border: Border.all(width: 1),
                  ),
                ),
              ),
              Positioned(
                left: 25.66,
                top: 6,
                child: Container(
                  width: 100,
                  height: 45,
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '${userData['shareCount']}', // Valor dinámico del contador
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Compartidos',
                        style: TextStyle(
                          color: Color(0xFF007DED),
                          fontSize: 12,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w500,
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
                Positioned(
            left: 0,
            top: 165,
            child: Container(
              width: 285,
              height: 30,
              decoration: BoxDecoration(
                      border: Border(
        bottom: BorderSide(color: Color(0xFF0B8C38), width: 1), // Borde solo en la parte inferior
      ), // Borde solo en la parte inferior
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 170,
            child: Text(
              formattedDate,
              style: TextStyle(
                color: Color(0xFF0B8C38),
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
/*ElevatedButton(
style: ElevatedButton.styleFrom(
primary: Colors.red,
onPrimary: Colors.white,
minimumSize: Size(double.infinity, 50),
),
child: Text('Cerrar sesión'),
onPressed: 
_signOut,

),*/
                          Positioned(
            left: 0,
            top: 195,
            child: Container(
              width: 285,
              height: 30,
              decoration: BoxDecoration(
                      border: Border(
        bottom: BorderSide(color: Color(0xFF0B8C38), width: 1), // Borde solo en la parte inferior
      ), // Borde solo en la parte inferior
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 200,
            child: Text(
              userFaculty,
              style: TextStyle(
                color: Color(0xFF0B8C38),
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
                          Positioned(
            left: 0,
            top: 225,
            child: Container(
              width: 295,
              height: 30,
              decoration: BoxDecoration(
                      border: Border(
        bottom: BorderSide(color: Color(0xFF0B8C38), width: 1), // Borde solo en la parte inferior
      ), // Borde solo en la parte inferior
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 230,
            child: Text(
              userEmail,
              style: TextStyle(
                color: Color(0xFF0B8C38),
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),


Positioned(
  top: 300,
  child: Container(
  width: MediaQuery.of(context).size.width,
  height: 3,
  decoration: BoxDecoration(color: Color(0xFF0B8C38)),
),
),


Positioned(
  top: 330,
   child: Padding(
  padding: EdgeInsets.symmetric(horizontal: 38,vertical: 50),
  child: Container(
    
  width: 332.39,
  height: 307.55,
  child: Column(
    
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 332.39,
        height: 39.68,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 37.03,
              child: Container(
                width: 332.39,
                height: 2.65,
                decoration: BoxDecoration(color: Color(0xFF0B8C38)),
              ),
            ),
            
Positioned(
  left: 0,
  top: 0,
  child: InkWell(
    onTap: () {
     Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => NotificationCenterPage()),
    );
    },
    child: Container(
      width: 325.27, // Ancho ajustado para incluir el texto y el icono
      height: 31.74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 300,
            height: 29,
            child: Text(
              'Centro de Notificaciones',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w500,
              ),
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
),
          ],
        ),
      ),
      const SizedBox(height: 22),
      Container(
        width: 332.39,
        height: 42.32,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 39.68,
              child: Container(
                width: 332.39,
                height: 2.65,
                decoration: BoxDecoration(color: Color(0xFF0B8C38)),
              ),
            ),

Positioned(
  left: 0,
  top: 0,
  child: InkWell(
    onTap: () {
      // Acción al tocar, por ejemplo, navegar a la pantalla de cuenta
      Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => ProfilePage()),
);
    },
    child: Container(
      width: 325.73, // Ancho ajustado para incluir el texto y el icono
      height: 31.74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 67,
            height: 29,
            child: Text(
              'Cuenta',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w500,
              ),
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
),
          ],
        ),
      ),
      const SizedBox(height: 22),
      Container(
        width: 332.39,
        height: 39.68,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 37.03,
              child: Container(
                width: 332.39,
                height: 2.65,
                decoration: BoxDecoration(color: Color(0xFF0B8C38)),
              ),
            ),
Positioned(
  left: 0,
  top: 0,
  child: InkWell(
    onTap: () {
      // Acción al tocar, por ejemplo, navegar a la pantalla de cuenta
        Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => AboutPage(),
    ),
  );
    },
    child: Container(
      width: 325.73, // Ancho ajustado para incluir el texto y el icono
      height: 31.74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 67,
            height: 29,
            child: Text(
              'Acerca',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w500,
              ),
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
),
          ],
        ),
      ),
      const SizedBox(height: 22),
            Container(
        width: 332.39,
        height: 39.68,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 37.03,
              child: Container(
                width: 332.39,
                height: 2.65,
                decoration: BoxDecoration(color: Color(0xFF0B8C38)),
              ),
            ),
Positioned(
  left: 0,
  top: 0,
  child: InkWell(
    onTap: () {
      // Acción al tocar, por ejemplo, navegar a la pantalla de cuenta
      Navigator.push(context, MaterialPageRoute(builder: (context) => Ayuda(
          eventoId: '63dc5tdQSugb32wjOYW7',esAdmin: true,)));
    },
    child: Container(
      width: 325.73, // Ancho ajustado para incluir el texto y el icono
      height: 31.74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 67,
            height: 29,
            child: Text(
              'Ayuda',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w500,
              ),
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
),
          ],
        ),
      ),
      const SizedBox(height: 18),

    ],
  ),
  
)
),

),




        ],
      ),
    );
  }
}

