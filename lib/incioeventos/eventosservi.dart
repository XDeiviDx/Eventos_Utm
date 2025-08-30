import 'package:cloud_firestore/cloud_firestore.dart';


class EventosService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<void> agregarEventoFavorito(String userId, Map<String, dynamic> evento) async {
    try {
      String eventoId = evento['id'];
      DocumentReference userRef = _firestore.collection('Usuarios').doc(userId);

      DocumentSnapshot eventoSnapshot = await userRef.collection('EventosFavoritos').doc(eventoId).get();
      if (!eventoSnapshot.exists) {
        await userRef.collection('EventosFavoritos').doc(eventoId).set(evento);
      } else {
        print('El evento ya está en la lista de favoritos');
      }
    } catch (error) {
      print("Error al agregar el evento a favoritos: $error");
    }
  }

  static Future<void> eliminarEventoFavorito(String userId, String eventoId) async {
    try {
      DocumentReference userRef = _firestore.collection('Usuarios').doc(userId);
      await userRef.collection('EventosFavoritos').doc(eventoId).delete();
    } catch (error) {
      print("Error al eliminar el evento de favoritos: $error");
    }
  }

  static Future<bool> esEventoFavorito(String userId, String eventoId) async {
    try {
      DocumentReference userRef = _firestore.collection('Usuarios').doc(userId);
      DocumentSnapshot eventoSnapshot = await userRef.collection('EventosFavoritos').doc(eventoId).get();
      return eventoSnapshot.exists;
    } catch (error) {
      print("Error al verificar si el evento está en favoritos: $error");
      return false;
    }
  }

  static Future<void> incrementarContadorCompartir(String userId) async {
    try {
      DocumentReference userRef = _firestore.collection('Usuarios').doc(userId);
      await _firestore.runTransaction((transaction) async {
        DocumentSnapshot userSnapshot = await transaction.get(userRef);
        int currentShareCount = userSnapshot['shareCount'] ?? 0;
        transaction.update(userRef, {'shareCount': currentShareCount + 1});
      });
    } catch (error) {
      print("Error al incrementar el contador de compartir: $error");
    }
  }
}