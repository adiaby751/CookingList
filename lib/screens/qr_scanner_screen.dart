import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/recette_service.dart';
import 'recette_detail_screen.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({Key? key}) : super(key: key);

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final _recetteService = RecetteService();
  bool _isScanned = false;

  void _handleDetection(BarcodeCapture barcodes) {
    if (_isScanned) return;

    for (final barcode in barcodes.barcodes) {
      final qrData = barcode.rawValue ?? '';
      
      if (qrData.contains('cookinglist://recette/')) {
        setState(() => _isScanned = true);
        final recetteId = qrData.replaceFirst('cookinglist://recette/', '');
        
        try {
          final recette = _recetteService.getRecetteById(recetteId);
          if (recette != null) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => RecetteDetailScreen(recette: recette),
              ),
            );
          } else {
            _showError('Recette non trouvée');
          }
        } catch (e) {
          _showError('Erreur: $e');
        }
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    setState(() => _isScanned = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanner QR Code'),
        centerTitle: true,
      ),
      body: MobileScanner(
        onDetect: _handleDetection,
      ),
    );
  }
}

