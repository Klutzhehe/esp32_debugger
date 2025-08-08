import 'package:flutter/material.dart';
import 'package:flutter_libserialport/flutter_libserialport.dart';

class SerialMonitorPage extends StatefulWidget {
  @override
  _SerialMonitorPageState createState() => _SerialMonitorPageState();
}

class _SerialMonitorPageState extends State<SerialMonitorPage> {
  List<String> _availablePorts = [];
  String? _selectedPort;
  SerialPort? _port;
  List<String> _log = [];

  @override
  void initState() {
    super.initState();
    _initPorts();
  }

  void _initPorts() {
    setState(() {
      _availablePorts = SerialPort.availablePorts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                DropdownButton<String>(
                  value: _selectedPort,
                  hint: Text('Select Port'),
                  items: _availablePorts.map((port) {
                    return DropdownMenuItem(value: port, child: Text(port));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedPort = value;
                    });
                  },
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _selectedPort == null ? null : _connect,
                  child: Text('Connect'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _port == null ? null : _disconnect,
                  child: Text('Disconnect'),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _log.length,
                itemBuilder: (context, index) {
                  return Text(_log[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _connect() {
    if (_selectedPort != null) {
      _port = SerialPort(_selectedPort!);
      if (_port!.openReadWrite()) {
        final reader = SerialPortReader(_port!);
        reader.stream.listen((data) {
          setState(() {
            _log.add(String.fromCharCodes(data));
          });
        });
      }
    }
  }

  void _disconnect() {
    _port?.close();
    setState(() {
      _port = null;
    });
  }
}