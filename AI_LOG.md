IA utilizada: Gemini Pro - Modelo Neon

Prompts:

1. Planificación de la arquitectura y archivos a modificar
Prompt: Tengo un proyecto en Flutter que ya usa Provider y GetX (sin setState). Necesito implementar un chat sencillo sin WebSockets: un modelo Message (texto, emisor y fecha con fromJson y toJson), un ChatProvider con la lista de mensajes y un método send que llame a notifyListeners(), una pantalla ChatScreen con ListView.builder (mensajes propios a la derecha) y TextField con botón Enviar, accesible mediante Get.toNamed('/chat'), y un controlador GetX con .obs y Obx que desactive el botón si el campo está vacío. Plantea primero la estrategia y qué archivos habría que crear o modificar antes de escribir código.

Incoherencias: 0

2. Código en la pantalla del chat (chat_screen.dart)
Prompt: Siguiendo la planificación mencionada, redacta el código para la pantalla del chat impidiendo que se envíen mensajes vacíos y diferenciando los mensajes en función de si el autor soy Yo o no.

Incoherencias: 0