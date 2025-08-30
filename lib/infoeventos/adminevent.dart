

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_practica/incioeventos/inicioevento.dart';
import 'package:flutter_practica/infoeventos/compartir.dart';

import 'package:flutter_practica/infoeventos/imagenselect.dart';
import 'package:flutter_practica/infoeventos/leermas.dart';
import 'package:flutter_share/flutter_share.dart';

import 'package:map_launcher/map_launcher.dart';


import 'package:shared_preferences/shared_preferences.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';



class adminevent extends StatefulWidget {
      final Map<String, dynamic> evento;
        final User? user = FirebaseAuth.instance.currentUser;
  final String adminEmail = 'andresdavidgaming@gmail.com';
  final Function() actualizarPage1;
  
  
  
  

  adminevent({required this.evento, required this.actualizarPage1});
  
  
    @override
    State<adminevent> createState() => _admineventState();
    
  }
  
  class _admineventState extends State<adminevent> {
   
    //late List<Map<String, dynamic>> eventos;
  
  String _nuevoTexto = "";
  String eventoId = "";
  String _nuevaFechaHora= "";
  String _nuevoTextoGratuito="";
  String _nuevaUbicacion="";
  String _nuevoModo="";
  String _nuevoContenido="";
  String _nuevoEnlace="";
  String _nuevoOrganizador = "";
  

     String? imagenSeleccionada;
  
  File? image;
  @override
  void initState() {
    super.initState();
    _loadImageFromPreferences();
    
  }

  Future<void> _loadImageFromPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      imagenSeleccionada = prefs.getString('imagenSeleccionada');
    });
  }

  Future<void> _saveImageToPreferences(String imageUrl) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('imagenSeleccionada', imageUrl);
  }

 


  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: widget.key, 
      appBar: AppBar(
          leading: IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => inicioevento(currentIndex: (index) {
            setState(() {});
          })),
        );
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

Container(
  height: 290,
  child: Stack(
    
    children: [
      Container(
        margin: EdgeInsets.symmetric(horizontal: 40),
        width: 350,
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: Color(0x330B8C38)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: ClipRRect( // Envuelto la imagen con ClipRRect
          borderRadius: BorderRadius.circular(10),
          
          child: Image.network(
            widget.evento['imagenUrl'] ?? 'https://thumbs.dreamstime.com/b/vector-de-perfil-avatar-predeterminado-foto-usuario-medios-sociales-icono-183042379.jpg',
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
),
Positioned(
          left: 150, 
        top: 2,
child: ElevatedButton(
  onPressed: () async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ImageSelectContainer(),
      ),
    );

    if (result != null) {
      // Actualiza la base de datos con la nueva ruta
      await actualizarRutaEnBaseDeDatos(result);
      // Llama a setState para redibujar la interfaz de usuario con la nueva imagen
      
      setState(() {
        imagenSeleccionada = result;
      });
      // Actualiza la lista de eventos en la página principal
      
      widget.actualizarPage1().then((_) {
        // Refresca la pantalla actual después de actualizar la información
        setState(() {
          
        });
      });
    }
  },
        child: Text('Editar'),
           ),
      ),

    ],
  ),
),
Positioned(
  left: 30,
  right: 30,
  top: 200,
  child: GestureDetector(
    onTap: () {
      // Lógica al hacer clic en el texto para editarlo
      _mostrarDialogoEdicion(
        "Editar Título", "Nuevo Título", _nuevoTexto,
        (nuevoTitulo) {
         
        },
      );
    },
    child: Container(
      width: 336,
      height: 100,
      child: Center(
        child: _nuevoTexto.isNotEmpty // Mostrar TextField solo si _nuevoTexto no está vacío
            ? Text(
        _nuevoTexto,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFF0B8C38),
          fontSize: 18,
          fontFamily: 'Cabin',
          fontWeight: FontWeight.w700,
        ),
      )
            : Text(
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
                                  child: GestureDetector(
                                    onTap: () {
                                      // Lógica al hacer clic en el icono
                                      print('Icono de calendario clicado');
                                    },
                                    child: FaIcon(
                                      FontAwesomeIcons.calendarDay,
                                      color: Colors.black,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
Positioned(
  left: 60,
  top: 0,
  child: GestureDetector(
    onTap: () {
      // Lógica al hacer clic en el texto para editarlo
      _mostrarDialogoEdicion(
        "Editar Fecha y Hora", "Nueva Fecha y Hora", _nuevaFechaHora,
        (nuevaFechaHora) {
          setState(() {
            _nuevaFechaHora = nuevaFechaHora;
          });
        },
      );
    },
    child: Container(
      width: 261,
      
        child: _nuevaFechaHora.isNotEmpty
            ? Text(
                _nuevaFechaHora,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontFamily: 'Amaranth',
                  fontWeight: FontWeight.w700,
                  height: 0,
                ),
              )
            : Text(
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
  ),
),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
    onTap: () {
      // Agrega aquí la lógica que deseas ejecutar al hacer clic en el icono.
      print('Icono de calendario clicado');
    },
    child: SizedBox(
      width: 25,
      child: Icon(
        Icons.favorite_outline,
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
                                                              child: GestureDetector(
    onTap: () {
      // Lógica al hacer clic en el texto gratuito
      _mostrarDialogoEdicion(
        "Editar Texto Gratuito", "Nuevo Texto Gratuito", _nuevoTextoGratuito,
        (nuevoTextoGratuito) {
          setState(() {
            _nuevoTextoGratuito = nuevoTextoGratuito;
          });
          // Actualiza directamente en la base de datos
          actualizarTextoGratuitoEnBaseDeDatos(nuevoTextoGratuito);
        },
      );
    },
    child: SizedBox(
      width: 256,
      height: 42,
      child: _nuevoTextoGratuito.isNotEmpty
          ? Text(
              _nuevoTextoGratuito,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            )
          : Text(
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
),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: GestureDetector(
    onTap: () {
      // Agrega aquí la lógica que deseas ejecutar al hacer clic en el icono.
      print('Icono de calendario clicado');
    },
    child: SizedBox(
      width: 19.02,
      child: Icon(
        Icons.notifications_none,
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
    FontAwesomeIcons.mapLocation,  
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
                                                              child: GestureDetector(
    onTap: () {
      _mostrarDialogoEdicion(
        "Editar Ubicación",
        "Nueva Ubicación",
        _nuevaUbicacion,
        (nuevaUbicacion) {
          setState(() {
            _nuevaUbicacion = nuevaUbicacion;
          });
          actualizarTextoUbicacionEnBaseDeDatos(nuevaUbicacion);
        },
      );
    },
    child: SizedBox(
      width: 261,
      height: 42,
      child: _nuevaUbicacion.isNotEmpty
          ? Text(
              _nuevaUbicacion,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            )
          : Text(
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
),
Positioned(
  left: 360,
  top: 2,
  bottom: 8,
  child: Row(
    children: [
      GestureDetector(
        onTap: () {
          // Agrega aquí la lógica para abrir el enlace de Google Maps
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
      SizedBox(width: 8),
      GestureDetector(
        onTap: () {
         _mostrarDialogoEditarUbicacion();
          print('Editar información');
        },
        child: SizedBox(
          width: 19.02,
          child: Icon(
            Icons.edit,
            color: Colors.black,
            size: 25,
          ),
        ),
      ),
    ],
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
                                                              child: GestureDetector(
    onTap: () {
      _mostrarDialogoEdicion(
        "Editar Modo",
        "Nuevo Modo",
        _nuevoModo,
        (nuevoModo) {
          setState(() {
            _nuevoModo = nuevoModo;
          });
          actualizarTextoModoEnBaseDeDatos(nuevoModo);
        },
      );
    },
    child: SizedBox(
      width: 261,
      height: 42,
      child: _nuevoModo.isNotEmpty
          ? Text(
              _nuevoModo,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                height: 0,
              ),
            )
          : Text(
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
      GestureDetector(
        onTap: () {
          _mostrarDialogoEdicion('Acerca del evento', 'Contenido', _nuevoContenido,
              (nuevoContenido) {
            setState(() {
              _nuevoContenido = nuevoContenido;
            });
            
          });
        },
        child: SizedBox(
          width: 335,
          height: 42,
          child: _nuevoContenido.isNotEmpty
              ? Text(
                  _nuevoContenido,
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
                )
              : Text(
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
      ),
     
        TextButton(
          onPressed: () {
            // Lógica para dirigir a otra página para ver el contenido completo
            print('Ver más');
            Navigator.push(context, MaterialPageRoute(builder: (context) => VerMasPage(
          eventoId: widget.evento['id'],esAdmin: true,)));
          },
          child: Text('Ver más'),
        ),
    ],
  ),
),
                            
                            const SizedBox(height: 25),
Container(
  padding: const EdgeInsets.only(top: 20, bottom: 28, left: 12),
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
      GestureDetector(
        onTap: () {
          _mostrarDialogoEdicion(
            'Editar Enlace',
            'Nuevo Enlace',
            _nuevoEnlace,
            (nuevoEnlace) {
              setState(() {
                _nuevoEnlace = nuevoEnlace;
              });
              actualizarEnlaceEnBaseDeDatos(nuevoEnlace);
            },
          );
        },
        child: SizedBox(
          width: 335,
          height: 42,
          child: _nuevoEnlace.isNotEmpty
              ? Text(
                  _nuevoEnlace,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF06B2D9),
                    fontSize: 15,
                    fontFamily: 'Amaranth',
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                )
              : Text(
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
        ),
      ),
    ],
  ),
),
            Container(
              height: 350,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(

                    child: Container(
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
                  ),
                  const SizedBox(height: 35),
                 

                    Container(
    width: 300,
    height: 200,
    child: Stack(
      children: [
        Positioned(
          left: 10,
          top: 0,
          child: Image.network(
            widget.evento['imagenUr2'] ,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              print("Añadir imagen con éxito");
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
          left: 200,
          top: 100,
          child: ElevatedButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ImageSelectContainer(),
                ),
              );

              if (result != null) {
                // Actualiza la base de datos con la nueva ruta
                await actualizarRutaEnBaseDeDatos2(result);
                // Llama a setState para redibujar la interfaz de usuario con la nueva imagen
                setState(() {
                  imagenSeleccionada = result;
                });
                // Actualiza la lista de eventos en la página principal
                widget.actualizarPage1().then((_) {
                  // Refresca la pantalla actual después de actualizar la información
                  setState(() {});
                });
              }
            },
            child: Text('Editar'),
          ),
        ),

Positioned(
  left: 70.50,
  top: 138.26,
  child: GestureDetector(
    onTap: () {
      _mostrarDialogoEdicion(
        "Editar Organizador",
        "Nuevo Organizador",
        _nuevoOrganizador,
        (nuevoOrganizador) {
          setState(() {
            _nuevoOrganizador = nuevoOrganizador;
          });
          
        },
      );
    },
    child: Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        _nuevoOrganizador.isNotEmpty ? _nuevoOrganizador : widget.evento['organizador'],
        style: TextStyle(
          color: Colors.black,
          fontSize: 12,
          fontFamily: 'Amaranth',
          fontWeight: FontWeight.w400,
          height: 0,
        ),
      ),
    ),
  ),
),
Positioned(
  left: 108.50,
  top: 41.62,

child: ClipOval(
    child: Container(
      width: 80,
      height: 80,
color: Colors.grey,
      child: Image.network(
        widget.evento['imagenUr3'] ,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print("Añadir imagen con éxito");
          return Center(
            child: Text(
              'No hay una imagen seleccionada',
              style: TextStyle(color: Colors.red),
            ),
          );
        },
      ),
    ),
),
  
)
,
        Positioned(
          left: 50,
          top: 80,
          child: ElevatedButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ImageSelectContainer(),
                ),
              );

              if (result != null) {
                // Actualiza la base de datos con la nueva ruta
                await actualizarRutaEnBaseDeDatos3(result);
                // Llama a setState para redibujar la interfaz de usuario con la nueva imagen
                setState(() {
                  imagenSeleccionada = result;
                });
                // Actualiza la lista de eventos en la página principal
                widget.actualizarPage1().then((_) {
                  // Refresca la pantalla actual después de actualizar la información
                  setState(() {});
                });
              }
            },
            child: Text('Perfil'),
          ),
        ),
                          

                        ],
                      ),
                    ),
                  
                  const SizedBox(height: 35),
                  GestureDetector(

                    child: Container(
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
                  ),
                  SizedBox(height: 35),
                  
                  GestureDetector(

                    child: Container(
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
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
                    
ElevatedButton(
  onPressed: () async {
    await seleccionarFechaYHoraDelEvento();
  },
  child: Text('Establecer Fecha del Evento'),
)


              ],
            ),
          ),
        ),
      ),
    );
  }

  
void _mostrarDialogoEdicion(
  String titulo, String hintText, String valorInicial, Function(String) callback) async {
  TextEditingController controller = TextEditingController(text: valorInicial);
  await showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titulo),
        content: Container(
          width: double.maxFinite,
          child: TextField(
            controller: controller,
            onChanged: (nuevoTexto) {
              setState(() {
                if (titulo == "Editar Título") {
                  _nuevoTexto = nuevoTexto;
                } else if (titulo == "Editar Fecha y Hora") {
                  _nuevaFechaHora = nuevoTexto;
                } else if (titulo == "Editar Texto Gratuito") {
                  _nuevoTextoGratuito = nuevoTexto;
                } else if (titulo == "Editar Ubicación") {
                  _nuevaUbicacion = nuevoTexto;
                } else if (titulo == "Editar Modo") {
                  _nuevoModo = nuevoTexto;
                } else if (titulo == "Acerca del evento") {
                  _nuevoContenido = nuevoTexto;
                }else if (titulo == "Editar Organizador") {
                  _nuevoOrganizador = nuevoTexto;
                }
              });
            },
            decoration: InputDecoration(
              hintText: hintText,
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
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
            onPressed: () {
              String valor = controller.text.trim();

              if (valor.isNotEmpty) {
                callback(valor);

                // Actualizar en la base de datos según la sección
                if (titulo == "Editar Título") {
                  actualizarTituloEnBaseDeDatos(_nuevoTexto);
                } else if (titulo == "Editar Fecha y Hora") {
                  actualizarFechaEnBaseDeDatos(_nuevaFechaHora);
                } else if (titulo == "Editar Texto Gratuito") {
                  actualizarTextoGratuitoEnBaseDeDatos(_nuevoTextoGratuito);
                } else if (titulo == "Editar Ubicación") {
                  actualizarTextoUbicacionEnBaseDeDatos(_nuevaUbicacion);
                } else if (titulo == "Editar Modo") {
                  actualizarTextoModoEnBaseDeDatos(_nuevoModo);
                } else if (titulo == "Acerca del evento") {
                  actualizarAcercaDelEventoEnBaseDeDatos(_nuevoContenido);
                }else if (titulo == "Editar Organizador") {
                  actualizarOrganizadorEnBaseDeDatos(_nuevoOrganizador);
                }
              } else {
                print("No se subió");
              }

              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

  Future<void> actualizarRutaEnBaseDeDatos3(String nuevaRuta) async {
    try {
      await FirebaseFirestore.instance
          .collection('Eventos')
          .doc(widget.evento['id'])
          .update({'imagenUr3': nuevaRuta});
    } catch (error) {
      print("Error al actualizar la ruta en la base de datos: $error");
    }
  }
  Future<void> actualizarRutaEnBaseDeDatos2(String nuevaRuta) async {
    try {
      await FirebaseFirestore.instance
          .collection('Eventos')
          .doc(widget.evento['id'])
          .update({'imagenUr2': nuevaRuta});
    } catch (error) {
      print("Error al actualizar la ruta en la base de datos: $error");
    }
  }

  Future<void> actualizarRutaEnBaseDeDatos(String nuevaRuta) async {
    try {
      await FirebaseFirestore.instance
          .collection('Eventos')
          .doc(widget.evento['id'])
          .update({'imagenUrl': nuevaRuta});
    } catch (error) {
      print("Error al actualizar la ruta en la base de datos: $error");
    }
  }

Future<void> actualizarTituloEnBaseDeDatos(String nuevoTitulo) async {
  try {
    String nuevoTituloMinuscula = nuevoTitulo.toLowerCase();
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({
          'titulo': nuevoTitulo,
          'tituloMinuscula': nuevoTituloMinuscula,  // Actualizar la versión en minúsculas
        });
        

    

    setState(() {
      _nuevoTexto = nuevoTitulo;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Título actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el título en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el título'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
Future<void> actualizarFechaEnBaseDeDatos(String nuevaFecha) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'fecha': nuevaFecha});
        
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Fecha actualizada correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar la fecha en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar la fecha'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

Future<void> actualizarTextoGratuitoEnBaseDeDatos(String nuevoTextoGratuito) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'textoGratuito': nuevoTextoGratuito});

    setState(() {
      _nuevoTextoGratuito = nuevoTextoGratuito;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Texto gratuito actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el texto gratuito en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el texto gratuito'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

Future<void> actualizarTextoUbicacionEnBaseDeDatos(String nuevaUbicacion) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'ubicacion': nuevaUbicacion});

    setState(() {
      _nuevaUbicacion = nuevaUbicacion;
    });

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

Future<void> actualizarTextoModoEnBaseDeDatos(String nuevoModo) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'modo': nuevoModo});

    setState(() {
      _nuevoModo = nuevoModo;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Modo actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el modo en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el modo'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

Future<void> actualizarAcercaDelEventoEnBaseDeDatos(String nuevoContenido) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'acercaDelEvento': nuevoContenido});

    setState(() {
      _nuevoContenido = nuevoContenido;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Acerca del evento actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el acerca del evento en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el acerca del evento'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

Future<void> actualizarEnlaceEnBaseDeDatos(String nuevoEnlace) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'enlace': nuevoEnlace});

    setState(() {
      _nuevoEnlace = nuevoEnlace;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Enlace actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el enlace en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el enlace'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
Future<void> actualizarOrganizadorEnBaseDeDatos(String nuevoOrganizador) async {
  try {
    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(widget.evento['id'])
        .update({'organizador': nuevoOrganizador});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Organizador actualizado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
  } catch (error) {
    print("Error al actualizar el organizador en la base de datos: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error al actualizar el organizador'),
        duration: Duration(seconds: 2),
      ),
    );
  }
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
    String documentoId = widget.evento['id'];
    // ignore: unnecessary_null_comparison
    if (documentoId == null || documentoId.isEmpty) {
      print("ID del documento no proporcionado o vacío");
      return;
    }

    await FirebaseFirestore.instance
        .collection('Eventos')
        .doc(documentoId)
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

_mostrarDialogoEditarUbicacion() {
  TextEditingController latitudController = TextEditingController();
  TextEditingController longitudController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Editar Ubicación'),
        content: Column(
          children: [
            TextField(
              controller: latitudController,
              decoration: InputDecoration(labelText: 'Nueva Latitud'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: longitudController,
              decoration: InputDecoration(labelText: 'Nueva Longitud'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Cierra el diálogo
            },
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              double nuevaLatitud = double.parse(latitudController.text);
              double nuevaLongitud = double.parse(longitudController.text);
              GeoPoint nuevaUbicacion = GeoPoint(nuevaLatitud, nuevaLongitud);
              actualizarUbicacionEnBaseDeDatos(nuevaUbicacion);
              Navigator.pop(context); // Cierra el diálogo
            },
            child: Text('Guardar'),
          ),
        ],
      );
    },
  );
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
Future<void> seleccionarFechaYHoraDelEvento() async {
  DateTime? fechaSeleccionada = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime(2025),
  );

  if (fechaSeleccionada != null) {
    TimeOfDay? horaSeleccionada = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (horaSeleccionada != null) {
      DateTime fechaYHoraEvento = DateTime(
        fechaSeleccionada.year,
        fechaSeleccionada.month,
        fechaSeleccionada.day,
        horaSeleccionada.hour,
        horaSeleccionada.minute,
      );

      // Guardar la fecha y hora en Firestore
      await guardarFechaEventoEnFirestore(fechaYHoraEvento);
    }
  }
}

Future<void> guardarFechaEventoEnFirestore(DateTime fechaEvento) async {
  // Convertir DateTime a Timestamp de Firestore
  Timestamp timestampEvento = Timestamp.fromDate(fechaEvento);

  // Guardar el Timestamp en Firestore
  await FirebaseFirestore.instance.collection('Eventos').doc(widget.evento['id']).update({
    'estasemana': timestampEvento,
  });
}


}






  
  









  




