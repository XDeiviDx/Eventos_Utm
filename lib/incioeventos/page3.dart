import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';


import 'package:flutter_practica/infoeventos/compartir.dart';
import 'package:flutter_practica/infoeventos/userevent.dart';
import 'package:flutter_share/flutter_share.dart';
class Page3 extends StatefulWidget {
  
  const Page3({Key? key}) : super(key: key);

  @override
  _Page3State createState() => _Page3State();
}

class _Page3State extends State<Page3> {
  late List<Map<String, dynamic>> eventosFavoritos;
   
  List<Map<String, dynamic>> eventosSuscritos = [];
late User? currentUser;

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
      bool confirmacion = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Eliminar de favoritos'),
            content: Text('¿Estás seguro de que quieres quitar este evento de favoritos?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text('Cancelar'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text('Eliminar'),
              ),
            ],
          );
        },
      );

      // ignore: unnecessary_null_comparison
      if (confirmacion != null && confirmacion) {
        DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);
        await userRef.collection('EventosFavoritos').doc(evento['id']).delete();
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot userSnapshot = await transaction.get(FirebaseFirestore.instance.collection('Usuarios').doc(userId));
      int currentCount = userSnapshot['favoriteEventsCount'] ?? 0;
      currentCount = currentCount > 0 ? currentCount - 1 : 0; // Asegura que el contador no sea negativo
      transaction.update(FirebaseFirestore.instance.collection('Usuarios').doc(userId), {'favoriteEventsCount': currentCount});
    });
        // Actualizar la lista de eventos favoritos después de eliminar
        _obtenerEventosFavoritos();
      }
    } catch (error) {
      print("Error al eliminar el evento de favoritos: $error");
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
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
    eventosFavoritos = []; // Inicializa la lista vacía
    // Llama a la función para obtener los eventos favoritos al inicializar la página
    _obtenerEventosFavoritos();
    
  
    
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

      setState(() {});  // Actualiza la interfaz con la nueva información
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


  @override
  void dispose() {
    // Elimina la lista de eventos favoritos al salir de la página
    eventosFavoritos.clear();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Eventos Favoritos'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: eventosFavoritos.isNotEmpty
            ? ListView.builder(
                itemCount: eventosFavoritos.length,
                itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    // Acción al tocar el contenedor completo
                              Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => userevent(evento: eventosFavoritos[index]),
              
            ),
          );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10,left: 25),
                    child: Container(
                      width: 278,
                      height: 100,
                      margin: EdgeInsets.symmetric(vertical: 20),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            top: 0,
                            child: Container(
                              width: 120,
                              height: 90,
                              decoration: ShapeDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(eventosFavoritos[index]['imagenUrl'] ?? 'https://via.placeholder.com/89x80'),
                                  fit: BoxFit.cover,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 140,
                            top: 13,
                            child: Container(
                              width: 173,
                              height: 100,
                              child: Stack(
                                children: [
Positioned(
  left: 0,
  top: 0,
  child: Container(
    width: 173,
    height: 52,
    child: Text(
      eventosFavoritos[index]['titulo'] ?? '',
      style: TextStyle(
        color: Colors.black,
        fontSize: 13,
        fontFamily: 'Amaranth',
        fontWeight: FontWeight.w700,
        height: 1,  // Espaciado entre líneas
      ),
      maxLines: 3,  // Número máximo de líneas
      overflow: TextOverflow.ellipsis,  // Añade puntos suspensivos si es necesario
    ),
  ),
),
                                  Positioned(
                                    left: 1,
                                    top: 45,
                                    child: SizedBox(
                                      width: 150,
                                      child: Text(
                                        eventosFavoritos[index]['fecha'] ?? '',
                                        style: TextStyle(
                                          color: Color(0xFF0B8C38),
                                          fontSize: 13,
                                          fontFamily: 'Amaranth',
                                          fontWeight: FontWeight.w700,
                                          height: 0,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [

                                Container(
                                  width: 20,
                                  height: 20,
                                  margin: EdgeInsets.only(bottom: 20,right: 6),

                                  child: IconButton(
                                    iconSize: 20,
                                    icon: Icon(Icons.favorite),
                                    color: Colors.red,
                                    onPressed: () async {
                                      
                                      bool esFavorito = await esEventoFavorito(currentUser!.uid, eventosFavoritos[index]['id']);
                                      if (esFavorito) {
                                        eliminarEventoFavorito(currentUser!.uid, eventosFavoritos[index]);
                                      } else {
                                        agregarEventoFavorito(currentUser!.uid, eventosFavoritos[index]);
                                      }
                                      // Actualizar la lista de eventos favoritos después de agregar o eliminar
                                      _obtenerEventosFavoritos();
                                    },
                                  ),
                                ),
                                Container(
                                  width: 20,
                                  height: 20,
margin: EdgeInsets.only(bottom: 25,right: 6),
                                  child: IconButton(
                                    iconSize: 20,
                                    icon: Icon(Icons.share),
                                    onPressed: () async {
                                      ShortDynamicLink enlaceProfundo = await DynamicLinkService.generarEnlaceProfundo(eventosFavoritos[index]['id']);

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
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  );
                },
              )
            : Text('No hay eventos favoritos'),
      ),
    );
  }
 
}