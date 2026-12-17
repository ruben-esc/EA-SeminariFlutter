import 'package:flutter/material.dart';
import 'package:get/get.dart';

// GETX: controlador de la pantalla de chat.
// Guarda el texto escrito como observable (.obs) para activar/desactivar el botón Enviar con Obx
// sin necesidad de usar setState.
class ChatController extends GetxController {
  final textCtrl = TextEditingController();
  final text = ''.obs;

  bool get canSend => text.value.trim().isNotEmpty;

  void onTextChanged(String value) => text.value = value;

  void clear() {
    textCtrl.clear();
    text.value = '';
  }

  @override
  void onClose() {
    textCtrl.dispose();
    super.onClose();
  }
}
