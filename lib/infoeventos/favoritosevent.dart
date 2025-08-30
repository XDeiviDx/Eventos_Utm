import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> isEventFavorite(String eventId) async {
    User? user = _auth.currentUser;

    if (user != null) {
      DocumentSnapshot doc = await _firestore
          .collection('Eventos')
          .doc(user.uid)
          .collection('users')
          .doc(eventId)
          .get();

      return doc.exists;
    }

    return false;
  }

  Future<void> toggleFavorite(String eventId) async {
    User? user = _auth.currentUser;

    if (user != null) {
      DocumentReference eventRef = _firestore
          .collection('Eventos')
          .doc(user.uid)
          .collection('users')
          .doc(eventId);
bool isFavorite = await eventRef.get().then((doc) => doc.exists);
    if (isFavorite) {
      // Si ya es favorito, elimina el documento
      await eventRef.delete();
    } else {
      // Si no es favorito, crea el documento
      await eventRef.set({});
    }
  }
}
}