import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:go_router/go_router.dart';
import '../services/mock_service.dart';

class QrScanPage extends StatefulWidget {
  const QrScanPage({super.key});
  @override
  _QrScanPageState createState() => _QrScanPageState();
}
class _QrScanPageState extends State<QrScanPage> {
  final MockService svc = MockService();
  bool scanned=false;

  void _onDetect(BarcodeCapture capture) async {
    if (scanned) return;
    final code = capture.barcodes.first.rawValue ?? '';
    scanned = true;
    // In real app send code to backend /api/v1/scan
    // For mock: start session for booking id parsed from QR
    final session = await svc.startSession('mock-booking');
    // navigate to session page
    context.go('/session/${session.id}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan charger QR')),
      body: MobileScanner(onDetect: _onDetect),
    );
  }
}
