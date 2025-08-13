import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(GoldScannerApp());
}

class GoldScannerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gold Scanner',
      theme: ThemeData(primarySwatch: Colors.amber),
      home: ScannerHome(),
    );
  }
}

class ScannerHome extends StatefulWidget {
  @override
  _ScannerHomeState createState() => _ScannerHomeState();
}

class _ScannerHomeState extends State<ScannerHome> {
  GoogleMapController? mapController;
  final LatLng _center = const LatLng(37.7749, -122.4194);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gold Scanner')),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: LineChart(
              LineChartData(
                titlesData: FlTitlesData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 1),
                      FlSpot(1, 1.5),
                      FlSpot(2, 1.4),
                      FlSpot(3, 3.4),
                      FlSpot(4, 2),
                    ],
                    isCurved: true,
                    colors: [Colors.amber],
                    barWidth: 3,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: GoogleMap(
              onMapCreated: (controller) => mapController = controller,
              initialCameraPosition: CameraPosition(
                target: _center,
                zoom: 11.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
