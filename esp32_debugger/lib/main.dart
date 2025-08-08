import 'package:flutter/material.dart';
import 'http_client_page.dart';
import 'serial_monitor_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ESP32 Debugger',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('ESP32 Debugger'),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.http), text: "HTTP Client"),
                Tab(icon: Icon(Icons.computer), text: "Serial Monitor"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              HttpClientPage(),
              SerialMonitorPage(),
            ],
          ),
        ),
      ),
    );
  }
}