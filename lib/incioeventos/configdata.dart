import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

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
    userDoc = firestore.collection('users').doc(user!.uid);
    checkAndUpdateUserData();
  }

  Future<void> checkAndUpdateUserData() async {
    DocumentSnapshot userDocSnapshot = await userDoc.get();
    if (!userDocSnapshot.exists) {
      await userDoc.set({
        'photoURL': user?.photoURL ?? 'default_url',
        'displayName': user?.displayName ?? 'Usuario Anónimo',
        'joinDate': DateTime.now(),
        'favoriteEventsCount': 0,
        'shareCount': 0,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Perfil del Usuario'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            _buildUserInfo(),
            // Otros elementos de la interfaz de usuario para la mitad inferior de la pantalla
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfo() {
    return FutureBuilder<DocumentSnapshot>(
      future: userDoc.get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          }
          if (!snapshot.hasData) {
            return Text("No hay datos de usuario disponibles");
          }
          var userData = snapshot.data!.data() as Map<String, dynamic>;
          return Column(
            children: <Widget>[
              CircleAvatar(
                backgroundImage: NetworkImage(userData['photoURL']),
                radius: 50,
              ),
              SizedBox(height: 10),
              Text(userData['displayName'], style: TextStyle(fontSize: 20)),
              SizedBox(height: 10),
              Text('Se unió el: ${userData['joinDate'].toDate().toString()}'),
              SizedBox(height: 10),
              Text('Eventos Favoritos: ${userData['favoriteEventsCount'].toString()}'),
              SizedBox(height: 10),
              Text('Veces Compartido: ${userData['shareCount'].toString()}'),
            ],
          );
        }
        return CircularProgressIndicator();
      },
    );
  }
}