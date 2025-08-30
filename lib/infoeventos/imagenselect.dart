import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageSelectContainer extends StatefulWidget {

  @override
  _ImageSelectContainerState createState() => _ImageSelectContainerState();
}

class _ImageSelectContainerState extends State<ImageSelectContainer> {
  File? _selectedImage;
String? _imageUrl;
  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

Future<void> _saveChanges() async {
  if (_selectedImage == null) {
    // No hay imagen seleccionada para guardar
    return;
  }

  try {
    final Reference storageReference =
        FirebaseStorage.instance.ref().child('images/${DateTime.now()}.png');

    // Sube la imagen a Firebase Storage
    final UploadTask uploadTask = storageReference.putFile(_selectedImage!);

    // Espera a que la tarea de carga se complete y obtén la URL de la imagen
    await uploadTask.whenComplete(() async {
      _imageUrl = await storageReference.getDownloadURL();
      print('Imagen subida exitosamente. URL: $_imageUrl');
      // Aquí puedes realizar acciones adicionales si es necesario

      // Vuelve a la página anterior y pasa la URL como resultado
     
      Navigator.pop(context, _imageUrl);
      
    });
  } catch (e) {
    print('Error al subir la imagen a Firebase Storage: $e');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Editar Imagen'),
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
                      if (_selectedImage != null)
                        Image.file(
                          _selectedImage!,
                          height: 180,
                          width: 300,
                          fit: BoxFit.cover,
                        ),
                      ElevatedButton(
                        onPressed: _pickImage,
                        child: Text('Seleccionar imagen'),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveChanges,
                  child: Text('Guardar cambios'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}