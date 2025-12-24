import 'dart:convert';
import 'dart:io';
import 'serial_model.dart';

class SocketService {
  late Socket socket;
  Function(SerialModel)? onSerialReceived;

  Future<void> connect() async {
    socket = await Socket.connect('SERVER_IP', 3000);
    print('Connected to server');

    socket.listen((data) {
      try {
        final message = jsonDecode(String.fromCharCodes(data));
        if(message['serial'] != null) {
          SerialModel serial = SerialModel.fromJson(message);
          if(onSerialReceived != null) onSerialReceived!(serial);
        }
      } catch (e) {
        print('Error parsing server data: $e');
      }
    });

    // Handshake
    socket.write('HANDSHAKE_REQUEST');
  }

  void requestSerial() {
    socket.write('GET_SERIAL');
  }
}
