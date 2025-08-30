
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_practica/infoeventos/adminevent.dart';
import 'package:flutter_practica/infoeventos/compartir.dart';
import 'package:flutter_share/flutter_share.dart';

import 'package:uuid/uuid.dart';

import 'package:flutter_practica/infoeventos/userevent.dart';

class Page1 extends StatefulWidget {
  final User? user = FirebaseAuth.instance.currentUser;
  final String adminEmail = 'andresdavidgaming@gmail.com';

  @override
  _Page1State createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  late List<Map<String, dynamic>> eventos;
late bool esFavorito = false;
  late List<Map<String, dynamic>> eventosFavoritos;
late User? currentUser;

  @override
  void initState() {
    super.initState();
    eventos = [];
    
    _cargarEventos();
    _obtenerEventosFavoritos();
    checkAndUpdateUserData();
        currentUser = FirebaseAuth.instance.currentUser;
    eventosFavoritos = [];
    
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
        'facultad':"tu facultad",
        'email':widget.user?.email ?? 'email@unknown.com',
      });
    }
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
      Map<String, dynamic> eventoData = eventoSnapshot.data() as Map<String, dynamic>;

      // Verifica si el campo 'fecha' es de tipo Timestamp
      if (eventoData['fecha'] is Timestamp) {
        // Convierte el Timestamp a DateTime
        DateTime fechaEvento = (eventoData['fecha'] as Timestamp).toDate();
        // Actualiza la información de la fecha en la lista de eventos favoritos
        eventoData['fecha'] = fechaEvento;
      }

      eventosFavoritos[i] = eventoData;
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

  Future<void> _cargarEventos() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection('Eventos').get();
    if (mounted) {
      setState(() {
        eventos = querySnapshot.docs.map((evento) {
          Map<String, dynamic> eventoData = evento.data() as Map<String, dynamic>;
          eventoData['id'] = evento.id;
          return eventoData; 
        }).toList();

        // Filtra los eventos que deben mostrarse en "Esta semana"
        
      });
    }
  }
  




  @override
  Widget build(BuildContext context) {
    bool isAdmin =
        widget.user != null && widget.user!.email == widget.adminEmail;

    return Scaffold(
    appBar: AppBar(
      title: Text('Eventos'),
      automaticallyImplyLeading: false, 
      centerTitle: true, // Puedes cambiar el título aquí
      // Añade más propiedades al AppBar si lo necesitas
    ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            

Wrap(
  children: eventos.map((evento) {
    return GestureDetector(
      onTap: () {
        if (isAdmin) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => adminevent(
                evento: evento,
                actualizarPage1: _cargarEventos,
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => userevent(evento: evento),
              
            ),
          );
        }
      },
child: Container(
  width: 150,
  height: 200,
  margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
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
                      image: NetworkImage(evento['imagenUrl'] ?? 'https://via.placeholder.com/142x84'),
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
              }).toList(),
            ),
          ],
        ),
      ),
      floatingActionButton: isAdmin
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Lógica para agregar un nuevo evento
                    String nuevoEventoId = Uuid().v4();
                        String titulo = 'Nuevo Evento';  // Puedes cambiar esto según tus necesidades
    String tituloMinuscula = titulo.toLowerCase();
        double latitud = -1.045965987595958; // Ejemplo de latitud, reemplázalo con el valor real
    double longitud = -80.45556651003595; 
    
    DateTime now = DateTime.now();// Genera un nuevo ID único
                    FirebaseFirestore.instance
                        .collection('Eventos')
                        .doc(nuevoEventoId) // Asocia el nuevo ID al evento
                        .set({
                      'id': nuevoEventoId,
                      'titulo': 'Nuevo Evento',
                      'fecha': 'Fecha de Nuevo Evento',
                      'modo':'presencial',
                      'ubicacion':'presencial',
                      'organizador':'presencial',
                      'enlace':'presencial',
                      'acercaDelEvento':'presencial',
                      'textoGratuito':'presencial',
                      'imagenUr1':'',
                      'imagenUr2':'',
                      'imagenUr3':'',
                      'tituloMinuscula': tituloMinuscula,
                      'maps':GeoPoint(latitud, longitud),
                      'estasemana': Timestamp.fromDate(now),
                      
                      // Puedes agregar más campos según tus necesidades
                    }).then((_) {
                      _cargarEventos();
                    });
                  },
                  child: Text('Añadir evento'),
                ),
                
                
                SizedBox(width: 16.0),
                ElevatedButton(
                  onPressed: () {
                    // Lógica para mostrar un cuadro de diálogo y eliminar el evento seleccionado
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Eliminar Evento'),
                          content: Column(
                            children: [
                              Text('Selecciona el evento que deseas eliminar:'),
                              // Lista de eventos
                              Column(
                                children: eventos.map((evento) {
                                  return ListTile(
                                    title: Text(evento['titulo']),
                                    subtitle: Text(evento['fecha']),
                                   
                                    onTap: () {
                                      // Lógica para eliminar el evento seleccionado
                                      FirebaseFirestore.instance
                                          .collection('Eventos')
                                          .doc(evento['id'])
                                          .delete()
                                          .then((_) {
                                        _cargarEventos();
                                        
                                        Navigator.pop(context);
                                        print(" eliminar evento");
                                      }).catchError((error) {
                                        print(
                                            "Error al eliminar evento: $error");
                                      });




                                    
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('Cancelar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text('Eliminar evento'),
                ),
              ],
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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