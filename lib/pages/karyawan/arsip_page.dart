import 'package:flutter/material.dart';

import '../../models/karyawan.dart';
import '../../services/karyawan_service.dart';

class ArsipPage extends StatefulWidget {
  const ArsipPage({super.key});

  @override
  State<ArsipPage> createState() => _ArsipPageState();
}

class _ArsipPageState extends State<ArsipPage> {
  final _service = KaryawanService();

  late final _stream = _service.streamKaryawan(aktif: false);

  Future<void> _pulihkan(Karyawan k) async {
    try {
      await _service.pulihkan(k);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${k.nama} berhasil dipulihkan')));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arsip Karyawan')),
      body: StreamBuilder<List<Karyawan>>(
        stream: _stream,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: SelectableText('Error: ${snap.error}'));
          }

          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = snap.data!;

          if (list.isEmpty) {
            return const Center(child: Text('Arsip kosong'));
          }

          return ListView(
            children: [
              for (final k in list)
                ListTile(
                  leading: const Icon(Icons.person_off_outlined),
                  title: Text(k.nama),
                  subtitle: Text('${k.nik} • ${k.divisi}'),
                  trailing: TextButton(
                    onPressed: () => _pulihkan(k),
                    child: const Text('Pulihkan'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
