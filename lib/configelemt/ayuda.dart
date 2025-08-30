import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class Ayuda extends StatefulWidget {
  final String eventoId;
  final bool esAdmin;
  final Map<String, dynamic> evento;

  Ayuda({
    required this.eventoId,
    required this.esAdmin,
    this.evento = const {},
    Key? key,  // Agregamos un parámetro key aquí
  }) : super(key: key);

  @override
  _AyudaState createState() => _AyudaState();
}

class _AyudaState extends State<Ayuda> {
  QuillController _controller = QuillController.basic();
  late String contenido='';
  bool mostrarBarraDeHerramientas = false;
  // Asumiendo que tienes un controlador para QuillEditor
 
  @override
  void initState() {
    super.initState();
    _cargarContenido();
  }

Future<void> _cargarContenido() async {
  try {
    // Inicializar Firebase (debe llamarse antes de usar Firebase)
    await Firebase.initializeApp();

    // Obtener referencia a la colección de eventos en Firebase
    CollectionReference eventos = FirebaseFirestore.instance.collection('ayuda');

    // Obtener el documento del evento por su ID
    DocumentSnapshot eventoSnapshot = await eventos.doc(widget.eventoId).get();

    // Verificar si el documento existe
    if (eventoSnapshot.exists) {
      // El documento existe, obtener el contenido
      contenido = eventoSnapshot['contenido'] ?? '';

      // Si es un administrador, cargar el contenido en el editor
      if (widget.esAdmin) {
        _controller = QuillController(
          document: Document.fromJson(jsonDecode(contenido)),
          selection: TextSelection.collapsed(offset: 0),
        );
      }
    } else {
      // El documento no existe, crearlo si es un administrador
      if (widget.esAdmin) {
        await eventos.doc(widget.eventoId).set({'contenido': ''});
      }
    }

   contenido = _convertirContenidoQuillATextoLegible(contenido);
setState(() {});
  } catch (e) {
    print("Error al cargar el contenido: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ayuda'),
        actions: [
          if (widget.esAdmin)
            IconButton(
              icon: Icon(Icons.save),
              onPressed: () {
                _guardarCambios();
              },
              color: Colors.white,
            ),
          if (widget.esAdmin)
            IconButton(
              icon: Icon(mostrarBarraDeHerramientas ? Icons.visibility_off : Icons.visibility),
              onPressed: () {
                setState(() {
                  mostrarBarraDeHerramientas = !mostrarBarraDeHerramientas;
                });
              },
              color: Colors.white,
            ),
        ],
      ),
      body: Column(
        children: [
          if (widget.esAdmin && mostrarBarraDeHerramientas)
            QuillToolbar.simple(
              configurations: QuillSimpleToolbarConfigurations(
                controller: _controller,
                sharedConfigurations: const QuillSharedConfigurations(
                  locale: Locale('de'),
                ),
              ),
            ),
          if (widget.esAdmin)
            Expanded(
              child: QuillEditor.basic(
                configurations: QuillEditorConfigurations(
                  controller: _controller,
                  readOnly: !mostrarBarraDeHerramientas,
                ),
              ),
            )
          else
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  // Aquí va tu variable de contenido
                  contenido,
                  style: TextStyle(fontSize: 16.0),
                ),
              ),
            ),
        ],
      ),
    );
  }



void _guardarCambios() async {
  try {
    String nuevoContenido =
        jsonEncode(_controller.document.toDelta().toJson());

    await FirebaseFirestore.instance
        .collection('ayuda')
        .doc(widget.eventoId)
        .update({'contenido': nuevoContenido});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contenido actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al guardar los cambios en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al guardar los cambios'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
String _convertirContenidoQuillATextoLegible(String contenidoQuill) {
  try {
    List<dynamic> quillDelta = jsonDecode(contenidoQuill);
    StringBuffer textoLegible = StringBuffer();

    for (var entry in quillDelta) {
      if (entry is Map && entry.containsKey('insert')) {
        textoLegible.write(entry['insert']);
      }
    }

    return textoLegible.toString();
  } catch (e) {
    print("Error al convertir contenido Quill a texto legible: $e");
    return contenidoQuill; // Devuelve el contenido original en caso de error
  }
}

}