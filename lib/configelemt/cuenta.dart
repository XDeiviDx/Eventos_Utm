
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_practica/acerca/comousar.dart';
import 'package:flutter_practica/acerca/privacidad.dart';
import 'package:flutter_practica/acerca/soporte.dart';
import 'package:flutter_practica/configelemt/ayuda.dart';
import 'package:flutter_practica/login/loginsecion.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _selectedFaculty = 'Selecciona tu facultad';
  // ignore: unused_field
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();
  User? user = FirebaseAuth.instance.currentUser;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
late DocumentReference userDoc;
  @override
  void initState() {
    super.initState();
    _loadUserData();
    userDoc = firestore.collection('Usuarios').doc(user!.uid);
  }

  Future<void> _loadUserData() async {
    DocumentSnapshot userDoc = await firestore.collection('Usuarios').doc(user!.uid).get();
    Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
    setState(() {
      _nameController.text = userData['displayName'] ?? '';
      _emailController.text = userData['email'] ?? '';
      _selectedFaculty = userData['facultad'] ?? 'Selecciona tu facultad';
      if (userData['photoURL'] != null) {
        _imageFile = XFile(userData['photoURL']);
      }
    });
  }

  Future<void> _updateUserData() async {
    try {
      await firestore.collection('Usuarios').doc(user!.uid).update({
        'displayName': _nameController.text,
        'email': _emailController.text,
        'facultad': _selectedFaculty,
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Perfil actualizado con éxito')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al actualizar el perfil')));
    }
  }

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
        maxWidth: 150,
      );

      if (pickedFile != null) {
        setState(() {
          _imageFile = pickedFile;
        });

        String fileName = 'profile_${user!.uid}';
        FirebaseStorage storage = FirebaseStorage.instance;
        try {
          await storage.ref(fileName).putFile(File(pickedFile.path));
          String imageUrl = await storage.ref(fileName).getDownloadURL();

          await firestore.collection('Usuarios').doc(user?.uid).update({'photoURL': imageUrl});
        } catch (e) {
          print(e); // Manejar error de subida
        }
      }
    } catch (e) {
      print(e); // Manejar error de selección de imagen
    }
}

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Perfil de Usuario"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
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
            return _buildUserInterface(userData); // Pasar userData aquí
          }
          return CircularProgressIndicator();
        },
      ),
      
    ),
  );
}

Widget _buildUserInterface(Map<String, dynamic> userData) {
return Padding(
padding: EdgeInsets.all(30.0),
child: Column(

children: [
  
GestureDetector(
onTap: () {
pickImage();
},
child: CircleAvatar(
backgroundImage: NetworkImage(userData['photoURL'] ?? 'https://via.placeholder.com/140x118'),
radius: 50,
),
),
      SizedBox(height: 24),
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Nombre',
            suffixIcon: IconButton(
              icon: Icon(Icons.edit),
              onPressed: _changeUserName, // Cambiado para llamar a _changeUserName
            ),
          ),
          
        ),
      SizedBox(height: 16),
        TextFormField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: 'Correo/Descripción',
            suffixIcon: IconButton(
              icon: Icon(Icons.edit),
              onPressed: _changeEmailText,
            ),
          ),
        ),
      SizedBox(height: 24),
      DropdownButton<String>(
        value: _selectedFaculty,
        isExpanded: true,
        items: <String>[
          'Selecciona tu facultad',
          'Facultad de Ingeniería',
          'Facultad de Medicina',
          'Facultad de Ciencias Informaticas',
          'defecto',
          // Añade más facultades según sea necesario
        ].map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedFaculty = newValue!;
            _updateUserData(); // Actualizar la facultad en la base de datos cuando cambie
          });
        },
      ),
SizedBox(height: 200),
ElevatedButton(
style: ElevatedButton.styleFrom(
primary: Colors.red,
onPrimary: Colors.white,
minimumSize: Size(double.infinity, 50),
),
child: Text('Cerrar sesión'),
onPressed: 
_signOut,

),

SizedBox(height: 300),
    Positioned(
      left: 100,
      top: 850, // Ajustado
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Privacidad(eventoId: 'id', esAdmin: true),
            ),
          );
        },
        child: Text('PRIVACIDAD'),
        style: ElevatedButton.styleFrom(primary: Colors.red),
      ),
    ),
SizedBox(height: 20),
    Positioned(
      top: 900, // Ajustado
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Ayuda(eventoId: '63dc5tdQSugb32wjOYW7', esAdmin: true),
            ),
          );
        },
        child: Text('AYUDA'),
        style: ElevatedButton.styleFrom(primary: Colors.red),
      ),
    ),
SizedBox(height: 20),
    Positioned(
      top: 950, // Ajustado
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => comousar(eventoId: 'id', esAdmin: true),
            ),
          );
        },
        child: Text('COMO USAR'),
        style: ElevatedButton.styleFrom(primary: Colors.red),
      ),
    ),
SizedBox(height: 20),
    Positioned(
      top: 1000, // Ajustado
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Soporte(eventoId: 'id', esAdmin: true),
            ),
          );
        },
        child: Text('SOPORTE'),
        style: ElevatedButton.styleFrom(primary: Colors.red),
      ),
    ),
  ],
),
);


}

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
                              Navigator.push(context, 
                          MaterialPageRoute(builder: (context)=> Loginsecion()),
                          ); // O ajustar según la lógica de navegación de tu app
  }

    Future<void> _changeUserName() async {
    String newName = _nameController.text;
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Cambiar nombre'),
          content: TextField(
            controller: _nameController,
            decoration: InputDecoration(hintText: "Ingresa tu nuevo nombre"),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
                _nameController.text = newName; // Restaura el nombre original si se cancela
              },
            ),
            TextButton(
              child: Text('Guardar'),
              onPressed: () async {
                Navigator.of(context).pop();
                await _updateUserName(); // Guardar el nuevo nombre
              },
            ),
          ],
        );
      },
    );
  }

  // Función para actualizar el nombre en Firestore
  Future<void> _updateUserName() async {
    try {
      await firestore.collection('Usuarios').doc(user!.uid).update({
        'displayName': _nameController.text,
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Nombre actualizado con éxito')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al actualizar el nombre')));
    }
  }

  Future<void> _changeEmailText() async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Editar Texto'),
          content: TextField(
            controller: _emailController,
            decoration: InputDecoration(hintText: "Ingresa un nuevo texto"),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Guardar'),
              onPressed: () async {
                Navigator.of(context).pop();
                await _updateEmailText(); // Actualizar el texto en Firestore
              },
            ),
            
          ],
        );
      },
    );
  }

  // Función para actualizar el texto en Firestore
  Future<void> _updateEmailText() async {
    try {
      await firestore.collection('Usuarios').doc(user!.uid).update({
        'email': _emailController.text, // Aquí 'emailText' es el campo en Firestore
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Texto actualizado con éxito')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al actualizar el texto')));
    }
  }


  
}