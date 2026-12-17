import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/fcm_service.dart';

class FcmPage extends StatefulWidget {
  const FcmPage({super.key});

  @override
  State<FcmPage> createState() => _FcmPageState();
}

class _FcmPageState extends State<FcmPage> {
  late final Future<String?> _token = FcmService.instance.simpanToken();

  Future<void> _salinToken(String token) async {
    await Clipboard.setData(ClipboardData(text: token));

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Token FCM berhasil disalin')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi FCM')),
      body: FutureBuilder<String?>(
        future: _token,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Gagal mengambil token FCM:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final token = snapshot.data;

          if (token == null || token.isEmpty) {
            return const Center(child: Text('Token FCM belum tersedia.'));
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Icon(
                Icons.notifications_active,
                size: 64,
                color: Colors.teal,
              ),
              const SizedBox(height: 20),
              const Text(
                'Firebase Cloud Messaging',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              const Text(
                'Topic langganan:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const SelectableText(FcmService.topik),
              const SizedBox(height: 20),
              const Text(
                'Token FCM perangkat:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(token),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => _salinToken(token),
                icon: const Icon(Icons.copy),
                label: const Text('Salin Token'),
              ),
              const SizedBox(height: 24),
              const Text(
                'Cara pengujian:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text(
                '1. Buka Firebase Console.\n'
                '2. Pilih menu Messaging.\n'
                '3. Buat campaign notifikasi baru.\n'
                '4. Pilih pengiriman pesan uji.\n'
                '5. Tempel token FCM perangkat.\n'
                '6. Kirim notifikasi dan periksa perangkat.',
              ),
            ],
          );
        },
      ),
    );
  }
}
