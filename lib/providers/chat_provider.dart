import 'package:flutter/foundation.dart';

import '../models/message.dart';

// PROVIDER: estado compartido del chat (lista de mensajes en memoria).
class ChatProvider extends ChangeNotifier {
  static const String currentUser = 'Yo';

  final List<Message> messages = [
    Message(
      text: '¡Hola! Bienvenido al chat de soporte.',
      sender: 'Soporte',
      createdAt: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
    Message(
      text: 'Escribe un mensaje abajo para probar el envío.',
      sender: 'Soporte',
      createdAt: DateTime.now().subtract(const Duration(minutes: 1)),
    ),
  ];

  // Añade un nuevo mensaje a la lista y avisa a los widgets que escuchan
  void send(String text, {String sender = currentUser}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    messages.add(
      Message(
        text: trimmed,
        sender: sender,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
