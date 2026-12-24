import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Elige una imagen de la galería, la copia a la carpeta permanente de la app
/// (la caché del selector se puede borrar) y la deja ya cargada en memoria
/// para que se muestre al instante.
Future<String?> elegirImagenGuardada(BuildContext context) async {
  final archivo = await ImagePicker().pickImage(
      source: ImageSource.gallery, imageQuality: 70, maxWidth: 1280, maxHeight: 1280);
  if (archivo == null) return null;
  final dir = await getApplicationDocumentsDirectory();
  final destino = p.join(dir.path,
      'img_${DateTime.now().microsecondsSinceEpoch}${p.extension(archivo.path)}');
  await File(archivo.path).copy(destino);
  if (context.mounted) await precacheImage(FileImage(File(destino)), context);
  return destino;
}
