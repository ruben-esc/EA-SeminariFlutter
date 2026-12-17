// Modelo de mensaje para el chat sencillo (sin WebSockets).
class Message {
  final String text;
  final String sender;
  final DateTime createdAt;

  Message({
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  // Convierte un mapa JSON en un objeto Message
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      text: json['text'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  // Convierte el objeto Message en un mapa JSON (serialización)
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'sender': sender,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
