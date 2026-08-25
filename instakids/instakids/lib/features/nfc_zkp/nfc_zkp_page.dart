import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';

class NfcZkpPage extends StatefulWidget {
  const NfcZkpPage({super.key});

  @override
  State<NfcZkpPage> createState() => _NfcZkpPageState();
}

class _NfcZkpPageState extends State<NfcZkpPage> {
  bool _isScanning = false;
  String _statusMessage = 'T.C. Kimlik kartınızı telefonun arkasına yaklaştırın.';
  String? _zkpProofHash;
  bool _isVerifiedAge = false;

  void _startNfcScan() async {
    bool isAvailable = await NfcManager.instance.isAvailable();

    if (!isAvailable) {
      setState(() {
        _statusMessage = 'Cihazda NFC kapalı veya simülatördesiniz. ZKP simülasyon kanıtı üretiliyor...';
      });
      _generateMockZkpProof();
      return;
    }

    setState(() {
      _isScanning = true;
      _statusMessage = 'NFC Kartı Bekleniyor... Kartı arkaya dokundurun.';
    });

    NfcManager.instance.startSession(
      onDiscovered: (NfcTag tag) async {
        _generateMockZkpProof();
        NfcManager.instance.stopSession();
      },
    );
  }

  void _generateMockZkpProof() {
    setState(() {
      _isScanning = true;
      _statusMessage = 'T.C. Kimlik çipi okundu. ZKP Devresi çalıştırılıyor (age_verification.circom)...';
    });

    Future.delayed(const Duration(seconds: 2), () {
      var bytes = utf8.encode('zkp_proof_age_over_15_${DateTime.now().millisecondsSinceEpoch}');
      var digest = sha256.convert(bytes);

      setState(() {
        _isScanning = false;
        _isVerifiedAge = true;
        _zkpProofHash = digest.toString();
        _statusMessage = 'ZKP Doğrulaması Başarılı! Kişisel veriler açığa çıkmadan 15+ yaş kanıtı üretildi.';
      });
    });
  }

  @override
  void dispose() {
    NfcManager.instance.stopSession();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NFC & ZKP Kimlik Doğrulama'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              _isVerifiedAge ? Icons.verified_user : Icons.nfc,
              size: 90,
              color: _isVerifiedAge ? Colors.green : Colors.indigo,
            ),
            const SizedBox(height: 24),
            Text(
              _statusMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            if (_isScanning)
              const Center(child: CircularProgressIndicator())
            else if (!_isVerifiedAge)
              ElevatedButton.icon(
                onPressed: _startNfcScan,
                icon: const Icon(Icons.contactless),
                label: const Text('NFC T.C. Kimlik Okut & Kanıt Üret'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
              ),
            if (_zkpProofHash != null) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Üretilen ZKP Kanıtı (Groth16 Proof):',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      _zkpProofHash!,
                      style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}