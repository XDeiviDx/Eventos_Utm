// ignore_for_file: deprecated_member_use

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_practica/infoeventos/compartir.dart';
import 'package:flutter_practica/infoeventos/userevent.dart';
import 'package:flutter_share/flutter_share.dart';

class page2 extends StatefulWidget {
  const page2({Key? key}) : super(key: key);

  @override
  _page2State createState() => _page2State();
}

class _page2State extends State<page2> {
  TextEditingController _searchController = TextEditingController();
  Stream<QuerySnapshot<Map<String, dynamic>>>? _eventosStream;
  late List<Map<String, dynamic>> eventos;
late bool esFavorito = false;
  late List<Map<String, dynamic>> eventosFavoritos;
late User? currentUser;

  @override
  void initState() {
    super.initState();
    _cargarEventos();
        eventos = [];
    
    _obtenerEventosFavoritos();
        currentUser = FirebaseAuth.instance.currentUser;
    eventosFavoritos = []; // Cargar eventos al iniciar la página
  }

  void _cargarEventos() async {
    // Obtener eventos desde Firebase Firestore en tiempo real
    _eventosStream = FirebaseFirestore.instance.collection('Eventos').snapshots();
  }

void _realizarBusqueda(String searchTerm) {
  setState(() {
    // Convertir el término de búsqueda a minúsculas
    String searchTermLower = searchTerm.toLowerCase();

    // Filtrar eventos buscando fragmentos del título en minúsculas
    _eventosStream = FirebaseFirestore.instance
        .collection('Eventos')
        .where('tituloMinuscula', isGreaterThanOrEqualTo: searchTermLower)
        .where('tituloMinuscula', isLessThan: searchTermLower + 'z')
        .snapshots();
  });
}

 
  Future<void> _obtenerEventosFavoritos() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // Obtén la lista de eventos favoritos del usuario actual
      QuerySnapshot eventosFavoritosSnapshot = await FirebaseFirestore.instance
          .collection('Usuarios')
          .doc(user.uid)
          .collection('EventosFavoritos')
          .get();

      // Mapea los documentos a una lista de Mapas
      eventosFavoritos = eventosFavoritosSnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

      // Actualiza la información de cada evento desde la colección principal 'Eventos'
      await _actualizarInfoEventos();

          setState(() {
      
    }); // Actualiza la interfaz con la nueva información
    }
  }


  Future<void> _actualizarInfoEventos() async {
    for (int i = 0; i < eventosFavoritos.length; i++) {
      String eventoId = eventosFavoritos[i]['id'];
      DocumentSnapshot eventoSnapshot = await FirebaseFirestore.instance
          .collection('Eventos')
          .doc(eventoId)
          .get();

      if (eventoSnapshot.exists) {
        // Actualiza la información del evento en la lista de eventos favoritos
        eventosFavoritos[i] = eventoSnapshot.data() as Map<String, dynamic>;
      }
    }
  }
  Future<void> updateFavoriteEventsCount(bool addedToFavorites) async {
    DocumentReference userDocRef = FirebaseFirestore.instance.collection('Usuarios').doc(FirebaseAuth.instance.currentUser!.uid);

    FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot userSnapshot = await transaction.get(userDocRef);

      int currentCount = userSnapshot['favoriteEventsCount'] ?? 0;
      transaction.update(userDocRef, {
        'favoriteEventsCount': addedToFavorites ? currentCount + 1 : currentCount - 1
      });
    });
  }

Future<void> agregarEventoFavorito(String userId, Map<String, dynamic> evento) async {
  try {
    // Obtiene el ID del evento
    String eventoId = evento['id'];

    // Obtiene la referencia al documento del usuario en la colección 'Usuarios'
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    // Verifica si el evento ya está en la lista de favoritos
    DocumentSnapshot eventoSnapshot = await userRef.collection('EventosFavoritos').doc(eventoId).get();

    // Si el evento no está en favoritos, agrégalo
    if (!eventoSnapshot.exists) {
      await userRef.collection('EventosFavoritos').doc(eventoId).set(evento);
    } else {
      // Puedes manejar la lógica si el evento ya está en favoritos (por ejemplo, mostrar un mensaje)
      print('El evento ya está en la lista de favoritos');
    }
  } catch (error) {
    print("Error al agregar el evento a favoritos: $error");
    // Maneja el error según tus necesidades
  }
}
  Future<void> eliminarEventoFavorito(String userId, Map<String, dynamic> evento) async {
  try {
    // Obtiene la referencia al documento del usuario
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    // Elimina el evento de la colección de eventos favoritos del usuario
    await userRef.collection('EventosFavoritos').doc(evento['id']).delete();
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot userSnapshot = await transaction.get(FirebaseFirestore.instance.collection('Usuarios').doc(userId));
      int currentCount = userSnapshot['favoriteEventsCount'] ?? 0;
      currentCount = currentCount > 0 ? currentCount - 1 : 0; // Asegura que el contador no sea negativo
      transaction.update(FirebaseFirestore.instance.collection('Usuarios').doc(userId), {'favoriteEventsCount': currentCount});
    });
    // Puedes realizar otras acciones necesarias después de eliminar el evento de favoritos
  } catch (error) {
    print("Error al eliminar el evento de favoritos: $error");
    // Maneja el error según tus necesidades
  }
}
Future<bool> esEventoFavorito(String userId, String eventoId) async {
  try {
    // Obtiene la referencia al documento del usuario
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    // Verifica si el evento existe en la colección de eventos favoritos del usuario
    DocumentSnapshot eventoSnapshot = await userRef.collection('EventosFavoritos').doc(eventoId).get();

    // Devuelve true si el evento existe en favoritos, de lo contrario, devuelve false
    return eventoSnapshot.exists;
  } catch (error) {
    print("Error al verificar si el evento está en favoritos: $error");
    // Maneja el error según tus necesidades
    return false;
  }
}
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 31, right: 31, top: 45, bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Buscar por título',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        _realizarBusqueda(value);
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: StreamBuilder(
                stream: _eventosStream,
                builder: (context, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error: ${snapshot.error}'),
                    );
                  }

                  // Filtrar eventos según el término de búsqueda
                  final eventos = snapshot.data?.docs.map((evento) {
                    Map<String, dynamic> eventoData = evento.data() as Map<String, dynamic>;
                    eventoData['id'] = evento.id;
                    return eventoData;
                  }).toList();

return GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 10.0,
    mainAxisSpacing: 10.0,
  ),
  itemCount: eventos?.length ?? 0,
  itemBuilder: (context, index) {
    final evento = eventos![index];
    return GestureDetector(
      onTap: () {
        // Lógica para manejar la selección del evento
                 Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => userevent(evento: evento),
            ),
          );
      },
      child: Container(
        width: 145,
        height: 200,
        margin: EdgeInsets.symmetric(horizontal: 25, vertical: 0),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                width: 145,
                height: 200,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: Container(
                        width: 145,
                        height: 100,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                                evento['imagenUrl'] ?? 'https://via.placeholder.com/142x84'),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
              Positioned(
                left: 0,
                top: 110,
                child: Row(
                  children: [
                    SizedBox(
                      width: 120,
                      height: 60,
                      child: Text(
                        evento['titulo'],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      margin: EdgeInsets.only(bottom: 10),
                      
                    child: IconButton(
                      
                      icon: Icon(Icons.favorite),
                      
                      color: eventosFavoritos.any((favEvento) => favEvento['id'] == evento['id']) ? Colors.red : Colors.grey,
                      onPressed: () async {
                        bool esFavorito = eventosFavoritos.any((favEvento) => favEvento['id'] == evento['id']);
                        if (esFavorito) {
                          await eliminarEventoFavorito(currentUser!.uid, evento);
                        } else {
                          await agregarEventoFavorito(currentUser!.uid, evento);
                        }
                        _obtenerEventosFavoritos();
                      },
                       iconSize: 18,
                    ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                top: 170,
                child: Row(
                  children: [
                    SizedBox(
                      width: 120,
                      height: 60,
                      child: Text(
                        evento['fecha'],
                        style: TextStyle(
                          color: Color(0xFF0B8C38),
                          fontSize: 13,
                          fontFamily: 'Amaranth',
                          fontWeight: FontWeight.w700,
                          height: 1,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Positioned(
                                      left: 20,
                top: 100,
                      child:                                 Container(
                                  width: 20,
                                  height: 20,
margin: EdgeInsets.only(bottom: 40),
                                  child: IconButton(
                                    iconSize: 18,
                                    icon: Icon(Icons.share),
                                    onPressed: () async{
                                      ShortDynamicLink enlaceProfundo = await DynamicLinkService.generarEnlaceProfundo(evento['id']);

// Imprime la URL del enlace corto
print("Enlace Profundo: ${enlaceProfundo.shortUrl}");

  // Compartir el enlace a través de flutter_share
        String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
      await incrementarContadorCompartir(userId);
  await FlutterShare.share(
    title: '¡No te pierdas este increíble evento!',
    text: '¡Únete a nosotros en este evento!',
    linkUrl: enlaceProfundo.shortUrl.toString(),
  );
                                    },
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
          ],
        ),
      ),
    );
  },
);
                },
              ),
            ),
          ],
        ),
      );
    
  }
  Future<void> incrementarContadorCompartir(String userId) async {
  try {
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot userSnapshot = await transaction.get(userRef);
      int currentShareCount = userSnapshot['shareCount'] ?? 0;
      transaction.update(userRef, {'shareCount': currentShareCount + 1});
    });
  } catch (error) {
    print("Error al incrementar el contador de compartir: $error");
    // Maneja el error según tus necesidades
  }
}
}