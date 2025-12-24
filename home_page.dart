import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'serial_provider.dart';
import 'socket_service.dart';
import 'serial_model.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SocketService socketService = SocketService();

  @override
  void initState() {
    super.initState();
    socketService.onSerialReceived = (SerialModel serial) {
      Provider.of<SerialProvider>(context, listen: false).updateSerial(serial);
    };
    socketService.connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Serial Control')),
      body: Center(
        child: Consumer<SerialProvider>(
          builder: (context, provider, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if(provider.serial != null)
                  Text('Serial: ${provider.serial!.serial}\nStatus: ${provider.serial!.status}',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => socketService.requestSerial(),
                  child: Text('Get Serial'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
