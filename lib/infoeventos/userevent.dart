

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';


import 'package:flutter/material.dart';
import 'package:flutter_practica/configuracion/notification_service.dart';


import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/infoeventos/compartir.dart';
import 'package:flutter_practica/infoeventos/leermas.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:map_launcher/map_launcher.dart';



class userevent extends StatefulWidget {
  static String id = "userevent";
     final Map<String, dynamic> evento;
final User? user = FirebaseAuth.instance.currentUser;

  userevent({required this.evento});
  
  @override
  State<userevent> createState() => _usereventState();
}

class _usereventState extends State<userevent> {

  
  

Future<void> agregarEventoFavorito(String userId, Map<String, dynamic> evento) async {
  try {
    // Obtiene el ID del evento
    String eventoId = evento['id'];

    // Obtiene la referencia al documento del usuario en la colección 'Usuarios'
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    // Verifica si el evento ya está en la lista de favoritos
    DocumentSnapshot eventoSnapshot = await userRef.collection('EventosFavoritos').doc(eventoId).get();
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot userSnapshot = await transaction.get(FirebaseFirestore.instance.collection('Usuarios').doc(userId));
      int currentCount = userSnapshot['favoriteEventsCount'] ?? 0;
      transaction.update(FirebaseFirestore.instance.collection('Usuarios').doc(userId), {'favoriteEventsCount': currentCount + 1});
    });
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
late bool esFavorito=false;
  @override
  void initState() {
    super.initState();
    // Inicializar el estado al valor actual de esEventoFavorito
    obtenerEstadoFavorito();
   verificarEstadoSuscripcion();
   
  }

  Future<void> verificarEstadoSuscripcion() async {
  String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
  bool suscrito = await verificarSuscripcion(userId, widget.evento['id']);
  setState(() {
    notificacionesActivadas = suscrito;
  });
}
    Future<void> obtenerEstadoFavorito() async {
    // Obtén el ID único del usuario actual
    String userId = FirebaseAuth.instance.currentUser?.uid ?? "";

    // Obtén el estado inicial de esFavorito
    bool favorito = await esEventoFavorito(userId, widget.evento['id']);

    // Actualiza el estado
    setState(() {
      esFavorito = favorito;
    });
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
    // ignore: deprecated_member_use
    return WillPopScope(
  onWillPop: () async {
                  Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => inicioevento(currentIndex: (index) {
            setState(() {});
          })),
        );  // Maniobra personalizada al retroceder
    return false;  // Evita que el botón de retroceso nativo funcione normalmente
  },
    child: Scaffold(
      appBar: AppBar(
          leading: IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () {
      
              Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => inicioevento(currentIndex: (index) {
            setState(() {});
          })),
        );  // Regresa a la página anterior y pasa 'true'
    },
  ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 290,
                  child: Stack(
                    children: [
Positioned(
  left: 30,
  right: 30,
  top: 12,
  child: Container(
    width: 300,
    height: 180,
    decoration: ShapeDecoration(
      image: DecorationImage(
        image: NetworkImage(widget.evento['imagenUrl'] ?? 'https://thumbs.dreamstime.com/b/vector-de-perfil-avatar-predeterminado-foto-usuario-medios-sociales-icono-183042379.jpg'),
        fit: BoxFit.cover,
      ),
      shape: RoundedRectangleBorder(
        side: BorderSide(width: 1, color: Color(0x330B8C38)),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  ),
),
Positioned(
  left: 30,
  right: 30,
  top: 200,
  child: Container(
    width: 336,
    height: 100, // Ajustado a 100
    child: Center(
      child:            Text(
                widget.evento['titulo'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF0B8C38),
                  fontSize: 18,
                  fontFamily: 'Cabin',
                  fontWeight: FontWeight.w700,
                  height: 0,
                ),
              ),
    ),
  ),
),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                            
                            Container(
                              width: 338,
                              height: 34,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 12,
                                    top: 0,
                                    child: Container(
                                      width: 35.75,
                                      height: 34,
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            child: Container(
                                              width: 35.75,
                                              height: 34,
                                              decoration: ShapeDecoration(
                                                color: Color(0xFFA4BF42),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                              ),
                                            ),
                                          ),
Positioned(
  left: 9,
  top: 6,
  child: FaIcon(
    FontAwesomeIcons.calendarDay,  // Icono de calendario
    color: Colors.black,
    size: 20,
  ),
),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 60,
                                    top: 0,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 261,
                                            child: Text(
                widget.evento['fecha'],
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontFamily: 'Amaranth',
                  fontWeight: FontWeight.w700,
                  height: 0,
                ),
              ),
                                          ),
                                        ],
                                      ),
                                    
                                  ),
                                  
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
    onTap: () async {
      // Obtén el ID único del usuario actual
      String userId = FirebaseAuth.instance.currentUser?.uid ?? "";

      // Lógica para verificar si el evento ya está en favoritos
      bool esFavoritoActual = await esEventoFavorito(userId, widget.evento['id']);

      if (esFavoritoActual) {
        // Si ya es favorito, elimínalo de la lista
        eliminarEventoFavorito(userId, widget.evento);
      } else {
        // Si no es favorito, agrégalo a la lista
        agregarEventoFavorito(userId, widget.evento);
         
      }

      // Actualiza el estado después de agregar o eliminar el evento de favoritos
      setState(() {
        esFavorito = !esFavoritoActual;
      });
    },
    child: SizedBox(
      width: 25,
      child: Icon(
        esFavorito ? Icons.favorite : Icons.favorite_outline,
        color: Colors.red,
        size: 25,
      ),
    ),
  ),
),
                                ],
                              ),
                            ),
                            const SizedBox(height: 21),
                            Container(
                              width: 339,
                              height: 34,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left:12,
                                    top: 0,
                                    child: Container(
                                      width: 35.81,
                                      height: 34,
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            child: Container(
                                              width: 35.81,
                                              height: 34,
                                              decoration: ShapeDecoration(
                                                color: Color(0xFFA4BF42),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                              ),
                                            ),
                                          ),
Positioned(
  left: 12,
  top: 6,
  child: FaIcon(
    FontAwesomeIcons.dollarSign,  // Icono de calendario
    color: Colors.black,
    size: 20,
  ),
),
                                        ],
                                      ),
                                    ),
                                  ),

                                  
                                  Positioned(
                                    left: 60,
                                    top: 5,
                                    child: SizedBox(
                                      width: 256,
                                      child: Text(
              widget.evento['textoGratuito'],
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            ),
                                    ),
                                  ),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
    onTap: () {
      String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
      if (notificacionesActivadas) {
         desuscribirseEvento(userId, widget.evento['id']);
        eliminarTodosEventosNotificados(userId);
      } else {
         suscribirseEvento(userId, widget.evento['id']);
        agregarEventoNotificado(userId, widget.evento); 
      }
      setState(() {
        notificacionesActivadas = !notificacionesActivadas;
      });
    },
    child: SizedBox(
      width: 19.02,
      child: Icon(
        notificacionesActivadas ? Icons.notifications_active : Icons.notifications_none,
        color: Colors.yellow,
        size: 25,
      ),
    ),
  ),
),
                                ],
                              ),
                            ),
                            const SizedBox(height: 21),
                            Container(
                              width: 337.98,
                              height: 38,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 12,
                                    top: 0,
                                    child: Container(
                                      width: 35.59,
                                      height: 34,
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            child: Container(
                                              width: 35.59,
                                              height: 34,
                                              decoration: ShapeDecoration(
                                                color: Color(0xFFA4BF42),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                              ),
                                            ),
                                          ),
Positioned(
  left: 8,
  top: 6,
  child: FaIcon(
    FontAwesomeIcons.mapLocation,  // Icono de calendario
    color: Colors.black,
    size: 20,
  ),
),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 60,
                                    top: 2,
                                    child: SizedBox(
                                      width: 261,
                                      child: Text(
              widget.evento['ubicacion'],
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            ),
                                    ),
                                  ),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
    onTap: () {
      // Agrega aquí la lógica que deseas ejecutar al hacer clic en el icono.
      abrirGoogleMapsDesdeBaseDeDatos();
    },
    child: SizedBox(
      width: 19.02,
      child: Icon(
        Icons.map,
        color: Colors.black,
        size: 25,
      ),
    ),
  ),
),

                                ],
                              ),
                            ),
                            const SizedBox(height: 21),
                            Container(
                              width: 336,
                              height: 34,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 12,
                                    top: 0,
                                    child: Container(
                                      width: 35.92,
                                      height: 34,
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            child: Container(
                                              width: 35.92,
                                              height: 34,
                                              decoration: ShapeDecoration(
                                                color: Color(0xFFA4BF42),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                              ),
                                            ),
                                          ),
Positioned(
  left: 8,
  top: 5,
  child: FaIcon(
    FontAwesomeIcons.camera,  // Icono de calendario
    color: Colors.black,
    size: 20,
  ),
),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 60,
                                    top: 6,
                                    child: SizedBox(
                                      width: 261,
                                      child: Text(
              widget.evento['modo'],
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            ),
                                    ),
                                  ),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
onTap: () async {
  // Genera un enlace único para este evento
ShortDynamicLink enlaceProfundo = await DynamicLinkService.generarEnlaceProfundo(widget.evento['id']);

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
    child: SizedBox(
      width: 19.02,
      child: Icon(
        Icons.share,
        color: Colors.black,
        size: 25,
      ),
    ),
  ),
),
                                ],
                              ),
                            ),
                            const SizedBox(height: 35),
                            Container(
                              padding: const EdgeInsets.only(left: 12),
                              width: 335,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  
                                  Text(
                                    'Acerca del evento',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontFamily: 'Amaranth',
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  SizedBox(
                                    
                                    width: 335,
                                    height: 42,
                                    child: Text(
                  widget.evento['acercaDelEvento'],
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Color(0xD80D0C0C),
                    fontSize: 12,
                    fontFamily: 'Amaranth',
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
                                  ),
                                          TextButton(
          onPressed: () {
            // Lógica para dirigir a otra página para ver el contenido completo
            print('Ver más');
                        Navigator.push(context, MaterialPageRoute(builder: (context) => VerMasPage(
          eventoId: widget.evento['id'],esAdmin: false,)));
          },
          child: Text('Ver más'),
        ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 5),
                            Container(
                              padding: const EdgeInsets.only(top: 15, bottom: 28,left: 12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Enlace del evento ',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontFamily: 'Amaranth',
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
Text(
                  widget.evento['enlace'],
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF06B2D9),
                    fontSize: 15,
                    fontFamily: 'Amaranth',
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 25),
                            Container(
                              height: 350,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 300,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          width: 2,
                                          strokeAlign: BorderSide.strokeAlignCenter,
                                          color: Color(0xFF0B8C38),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 35),
                                  Container(
                                    width: 300,
                                    height: 200,
                                    child: Stack(
                                      children: [
        Positioned(
          left: 0,
          top: 0,
          child: Image.network(
            widget.evento['imagenUr2'] ,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              
              return Center(
                child: Text(
                  'No hay una imagen seleccionada',
                  style: TextStyle(color: Colors.red),
                ),
              );
            },
          ),
        ),
                                        Positioned(
                                          left: 50,
                                          top: 138.26,
                                          child: Text(
         widget.evento['organizador'],
        style: TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontFamily: 'Amaranth',
          fontWeight: FontWeight.w800,
          height: 0,
        ),
      ),
                                        ),
                                        Positioned(
                                          left: 115,
                                          top: 41.62,
                                          child: Container(
                                            width: 80,
                                            height: 80,
                                            decoration: ShapeDecoration(
      image: DecorationImage(
        image: NetworkImage(widget.evento['imagenUr3'] ?? 'https://thumbs.dreamstime.com/b/vector-de-perfil-avatar-predeterminado-foto-usuario-medios-sociales-icono-183042379.jpg'),
        fit: BoxFit.cover,
      ),
                                              shape: OvalBorder(),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 35),
                                  Container(
                                    width: 300,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          width: 2,
                                          strokeAlign: BorderSide.strokeAlignCenter,
                                          color: Color(0xFF0B8C38),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 35),
                                  Container(
                                    width: 300,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          width: 2,
                                          strokeAlign: BorderSide.strokeAlignCenter,
                                          color: Color(0xFF0B8C38),
                                        ),
                                      ),
                                    ),
                                  ),
                                  

                                ],
                              ),
                              
                            ),
                            
                            SizedBox(height: 50),

                          ],
                          
                        ),
                        
                      ),
                      
      ),
      ),
    ),
                  );

    
  }

  Future<GeoPoint?> obtenerUbicacionDesdeBaseDeDatos() async {
  try {
    // Obtén la referencia del documento en la colección 'Eventos'
    DocumentSnapshot eventoSnapshot = await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .get();

    // Verifica si el documento existe y contiene la clave 'maps'
    if (eventoSnapshot.exists && eventoSnapshot.data() != null) {
      GeoPoint? ubicacion = eventoSnapshot['maps'];
      return ubicacion;
    } else {
      // Si no se encuentra la ubicación, puedes retornar null o manejarlo de acuerdo a tus necesidades.
      return null;
    }
  } catch (error) {
    print("Error al obtener la ubicación desde la base de datos: $error");
    // Maneja el error según tus necesidades, puedes retornar null o lanzar una excepción.
    return null;
  }
}

Future<void> actualizarUbicacionEnBaseDeDatos(GeoPoint nuevaUbicacion) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'maps': nuevaUbicacion});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ubicación actualizada correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar la ubicación en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar la ubicación'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

  void abrirGoogleMapsDesdeBaseDeDatos() async {
  GeoPoint? ubicacion = await obtenerUbicacionDesdeBaseDeDatos();

  if (ubicacion != null) {
    double latitud = ubicacion.latitude;
    double longitud = ubicacion.longitude;


    try {
      await MapLauncher.showDirections(
        mapType: MapType.google,
        destination: Coords(latitud, longitud),

      );
    } catch (e) {
      print('Error al abrir Google Maps: $e');
    }
  } else {
    print('La ubicación no está disponible en la base de datos');
  }
}
bool notificacionesActivadas = false;




}








