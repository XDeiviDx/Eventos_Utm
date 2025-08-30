import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';

class DynamicLinkService {
  static Future<ShortDynamicLink> generarEnlaceProfundo(String eventoId) async {
    final DynamicLinkParameters parameters = DynamicLinkParameters(
      uriPrefix: 'https://flutterpractica.page.link',
      link: Uri.parse('https://flutterpractica.page.link/mVFa/$eventoId'),
      
      androidParameters: const AndroidParameters(
        packageName: 'com.example.flutter_practica', // Reemplaza con el nombre de tu paquete
      ),
    );

    final ShortDynamicLink shortLink =
        await FirebaseDynamicLinks.instance.buildShortLink(parameters);

    return shortLink;
  }
}