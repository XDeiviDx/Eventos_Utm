
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:timezone/timezone.dart' as tz;

// Instancia de FlutterLocalNotificationsPlugin
FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

// Función de inicialización de Firebase y configuración de notificaciones
Future<void> initFirebaseMessaging() async {
  // Inicialización de Firebase
  await Firebase.initializeApp();

  // Configuración de notificaciones locales para Android
  var initializationSettingsAndroid = AndroidInitializationSettings('app_icon');
  var initializationSettings = InitializationSettings(android: initializationSettingsAndroid);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  // Solicitar permiso y obtener token para FCM
  await FirebaseMessaging.instance.requestPermission();
  String? token = await FirebaseMessaging.instance.getToken();
  print("FCM Token: $token");

  // Configuración de los manejadores de mensajes
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  FirebaseMessaging.onMessage.listen(_onMessageHandler);
  FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);
}

// Manejador de mensajes en segundo plano
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

// Manejador de mensajes en primer plano
Future<void> _onMessageHandler(RemoteMessage message) async {
  print("onMessageHandler: ${message.messageId}");
  _showNotification(message.notification?.title, message.notification?.body);
}

// Manejador de mensajes cuando la aplicación se abre desde una notificación
Future<void> _onMessageOpenedApp(RemoteMessage message) async {
  print("onMessageOpenedApp: ${message.messageId}");
}

// Función para mostrar notificaciones
void _showNotification(String? title, String? body) async {
  var androidDetails = AndroidNotificationDetails(
    'channelId',
    'channelName',
    
    importance: Importance.max,
    priority: Priority.high,
  );
  var generalNotificationDetails = NotificationDetails(android: androidDetails);
  await flutterLocalNotificationsPlugin.show(
    0,
    title,
    body,
    generalNotificationDetails,
  );
}

Future<void> suscribirseEvento(String userId, String eventoId) async {
  String temaEvento = 'evento_$eventoId';
  await FirebaseMessaging.instance.subscribeToTopic(temaEvento);

  // Actualiza la suscripción en Firestore
  await FirebaseFirestore.instance
      .collection('Usuarios')
      .doc(userId)
      .collection('SuscripcionesEventos')
      .doc(eventoId)
      .set({'suscripto': true});
}

Future<void> desuscribirseEvento(String userId, String eventoId) async {
  String temaEvento = 'evento_$eventoId';
  await FirebaseMessaging.instance.unsubscribeFromTopic(temaEvento);

  // Actualiza la suscripción en Firestore
  await FirebaseFirestore.instance
      .collection('Usuarios')
      .doc(userId)
      .collection('SuscripcionesEventos')
      .doc(eventoId)
      .delete();
}

Future<bool> verificarSuscripcion(String userId, String eventoId) async {
  DocumentSnapshot suscripcionSnapshot = await FirebaseFirestore.instance
      .collection('Usuarios')
      .doc(userId)
      .collection('EventosNotificados')
      .doc(eventoId)
      .get();

  return suscripcionSnapshot.exists;
}

Future<void> programarNotificacion(DateTime fechaEvento, String titulo, String cuerpo) async {
  await flutterLocalNotificationsPlugin.zonedSchedule(
      0,
      titulo,
      cuerpo,
      tz.TZDateTime.from(fechaEvento, tz.local),
      const NotificationDetails(
          android: AndroidNotificationDetails(
              'tu_canal_id', 'tu_canal_nombre',
              channelDescription: 'Descripción de tu canal')),
      // ignore: deprecated_member_use
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime);
}


Future<void> eliminarTodosEventosNotificados(String userId) async {
  try {
    // Obtiene la referencia a la colección de eventos notificados del usuario
    CollectionReference eventosNotificadosRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId).collection('EventosNotificados');

    // Obtiene todos los documentos de eventos notificados
    QuerySnapshot eventosSnapshot = await eventosNotificadosRef.get();

    // Ejecuta un batch delete para todos los documentos encontrados
    WriteBatch batch = FirebaseFirestore.instance.batch();
    for (DocumentSnapshot ds in eventosSnapshot.docs) {
      batch.delete(ds.reference);
    }
    await batch.commit();

    // Puedes realizar otras acciones necesarias después de eliminar los eventos notificados
  } catch (error) {
    print("Error al eliminar todos los eventos notificados: $error");
    // Maneja el error según tus necesidades
  }
}



Future<void> agregarEventoNotificado(String userId, Map<String, dynamic> evento) async {
  try {
    // Obtiene el ID del evento
    String eventoId = evento['id'];

    // Obtiene la referencia al documento del usuario en la colección 'Usuarios'
    DocumentReference userRef = FirebaseFirestore.instance.collection('Usuarios').doc(userId);

    // Verifica si el evento ya está en la lista de favoritos
    DocumentSnapshot eventoSnapshot = await userRef.collection('EventosNotificados').doc(eventoId).get();

    // Si el evento no está en favoritos, agrégalo
    if (!eventoSnapshot.exists) {
      await userRef.collection('EventosNotificados').doc(eventoId).set(evento);
    } else {
      // Puedes manejar la lógica si el evento ya está en favoritos (por ejemplo, mostrar un mensaje)
      print('El evento ya está en la lista de favoritos');
    }
  } catch (error) {
    print("Error al agregar el evento a favoritos: $error");
    // Maneja el error según tus necesidades
  }
}


