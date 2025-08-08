
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HttpClientPage extends StatefulWidget {
  @override
  _HttpClientPageState createState() => _HttpClientPageState();
}

class _HttpClientPageState extends State<HttpClientPage> {
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  String _response = '';
  List<String> _paths = [];
  Map<String, List<FlSpot>> _plotData = {};
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildRequestTester(),
              SizedBox(height: 20),
              _buildContinuousPlotter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRequestTester() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Request Tester', style: Theme.of(context).textTheme.titleLarge),
            TextField(
              controller: _urlController,
              decoration: InputDecoration(labelText: 'URL'),
            ),
            TextField(
              controller: _bodyController,
              decoration: InputDecoration(labelText: 'Body (for POST)'),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(onPressed: _get, child: Text('GET')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: _post, child: Text('POST')),
              ],
            ),
            SizedBox(height: 10),
            Text('Response:'),
            Text(_response),
          ],
        ),
      ),
    );
  }

  Widget _buildContinuousPlotter() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Continuous Plotter', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 10),
            AspectRatio(
              aspectRatio: 1.7,
              child: LineChart(
                LineChartData(
                  lineBarsData: _plotData.entries.map((entry) {
                    return LineChartBarData(spots: entry.value, isCurved: true);
                  }).toList(),
                ),
              ),
            ),
            SizedBox(height: 10),
            ..._paths.map((path) => ListTile(title: Text(path))),
            ElevatedButton.icon(
              onPressed: _addPath,
              icon: Icon(Icons.add),
              label: Text('Add Path'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _startPolling, child: Text('Start')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: _stopPolling, child: Text('Stop')),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _get() async {
    try {
      final response = await http.get(Uri.parse(_urlController.text));
      setState(() {
        _response = response.body;
      });
    } catch (e) {
      setState(() {
        _response = e.toString();
      });
    }
  }

  void _post() async {
    try {
      final response = await http.post(
        Uri.parse(_urlController.text),
        body: _bodyController.text,
      );
      setState(() {
        _response = response.body;
      });
    } catch (e) {
      setState(() {
        _response = e.toString();
      });
    }
  }

  void _addPath() {
    showDialog(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          title: Text('Add Path to Monitor'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: "Enter path"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _paths.add(controller.text);
                  _plotData[controller.text] = [];
                });
                Navigator.pop(context);
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _startPolling() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      for (var path in _paths) {
        _fetchData(path);
      }
    });
  }

  void _stopPolling() {
    _timer?.cancel();
  }

  void _fetchData(String path) async {
    try {
      final response = await http.get(Uri.parse(path));
      final data = jsonDecode(response.body);
      setState(() {
        final now = DateTime.now().millisecondsSinceEpoch.toDouble();
        // Assuming the response is a number
        if (data is num) {
          _plotData[path]!.add(FlSpot(now, data.toDouble()));
        }
      });
    } catch (e) {
      // Handle error
    }
  }
}
