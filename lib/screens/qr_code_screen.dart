import 'package:flutter/material.dart';
import '../models/recette.dart';

class QrCodeScreen extends StatelessWidget {
  final Recette recette;

  const QrCodeScreen({Key? key, required this.recette}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final qrData = 'cookinglist://recette/${recette.id}';

    return Scaffold(
      appBar: AppBar(
        title: Text('QR Code - ${recette.nom}'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  recette.nom,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 2),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Image.network(
                    'https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=${Uri.encodeComponent(qrData)}',
                    width: 300,
                    height: 300,
                    errorBuilder: (context, error, stackTrace) {
                      return SizedBox(
                        width: 300,
                        height: 300,
                        child: Center(
                          child: Text('Impossible de générer le QR code'),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'ID Recette: ${recette.id}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Scannez ce QR code pour retrouver cette recette',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Retour'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}



